-----------------------------------------------------------------------------------------------------------

--Advanced SQL analysis

--56	Rank branches based on total revenue.	DENSE_RANK

	Select Branch
	,Convert(Decimal(18,2),Sum(sales)) as Total_Revenue
	,DENSE_RANK()Over(Order by Sum(sales) desc) as Rank
	from tbl_SM_Analysis
	Group by Branch

--57	Find the top 2 product lines in each branch by revenue.	CTE, ROW_NUMBER
	With CTE as 
	(
	Select Branch
	,Product_line
	,Convert(Decimal(18,2),Sum(sales)) as Total_Revenue
	,ROW_NUMBER()Over(Partition by Branch Order by Sum(sales) Desc ) as ROW_NO
	from tbl_SM_Analysis
	Group by Branch,Product_line
	)
	Select Branch,Product_line,Total_Revenue
	from CTE 
	Where ROW_NO <=2
--58	Calculate each branch's percentage contribution to total revenue.	Window functions

	Select Branch
	,Concat(Convert(Decimal(18,2),(Sum(Sales)*100.0/(Select Sum(Sales) from tbl_SM_Analysis))),' %')  as Branch_Contribution
	from tbl_SM_Analysis
	Group by Branch
	Order by Branch

--59	Calculate cumulative daily revenue.	SUM() OVER()
	
	Select Date   
	,sum(Sales) as Total_Revenue
	,SUM(Sum(Sales)) Over (Order by Date ) as Cumulative_Revenue
	from tbl_SM_Analysis
	Group by	Date
	Order BY	Date
	
--60	Calculate the previous day's revenue and compare it with the current day's revenue.	LAG

	WITH Daily_Sales AS
(
    SELECT Date,
           SUM(Sales) AS Current_Revenue
    FROM dbo.tbl_SM_Analysis
    GROUP BY Date
),
Previous_Sales AS
(
    SELECT Date,
           Current_Revenue,
           LAG(Current_Revenue,1,0) OVER (ORDER BY Date) AS Previous_Revenue
    FROM Daily_Sales
)
SELECT Date,
       Current_Revenue,
       Previous_Revenue,
       Current_Revenue - Previous_Revenue AS Revenue_Difference
FROM Previous_Sales
ORDER BY Date;


--61	Find product lines whose revenue is above the average product line revenue.	CTE, AVG
	
	with CTE as 
	(
	Select Product_line
	,Sum(Sales) as Total_Revenue
	,AVG(Sum(Sales))OVer() as AVG_1
	from tbl_SM_Analysis
	Group by Product_line
	)
	Select Product_line
	from CTE 
	where Total_Revenue > AVG_1

--62	Find branches whose revenue is above the average branch revenue.	Subquery

	with CTE as 
	(
	Select Branch
	,Sum(Sales) as Total_Revenue
	,AVG(Sum(Sales))OVer() as AVG_1
	from tbl_SM_Analysis
	Group by Branch
	)
	Select Branch,Total_Revenue,AVG_1
	from CTE 
	where Total_Revenue > AVG_1

--63	Calculate the revenue difference between each branch and the highest-revenue branch.	MAX, Window functions

	;WITH CTE AS
	(
	Select Branch
	,SUM(Sales) as Total_revenue
	--,MAX(SUM(Sales)) as H_Revenue
	From tbl_SM_Analysis
	Group by Branch
	)
	Select Branch,Total_revenue
	,MAX(Total_revenue)Over() as H_Revenue
	,(MAX(Total_revenue)Over()-Total_revenue) as Difference1
	from CTE

--64	Find the top payment method in each branch.	PARTITION BY
	With CTE as
	(
	Select Branch
	,Payment 
	,Count(Payment) as Payment_Count
	,DENSE_RANK()Over(Partition by Branch Order by Count(Payment) desc) as Rank
	from tbl_SM_Analysis
	Group by Branch,Payment
	)
	Select Branch,Payment,Payment_Count
	From CTE where Rank = 1

--65	Create a stored procedure that returns sales data between two dates.	Stored Procedure, Parameters

	Create Procedure uspsales_Data
	@FrDt Date
	,@ToDt Date
	As Begin
	Select *
	from tbl_SM_Analysis
	Where Date Between @FrDt and @ToDt
	Order by Date
	End

	Exec uspsales_Data	@FrDt = '2019/01/01'
						,@ToDt = '2019/01/31'

-------------------------------------------------------------------------------