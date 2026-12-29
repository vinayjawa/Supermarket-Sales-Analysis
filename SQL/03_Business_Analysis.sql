--Basic business analysis

--18	Calculate the total revenue generated.	SUM

	Select Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis

--19	Calculate the total quantity of products sold.	SUM

	Select SUM(Quantity) as Total_QTY_Sold 
	from tbl_SM_Analysis

--20	Calculate the total number of transactions.	COUNT

	Select Count(DISTINCT Invoice_ID) as Total_Transactions
	from tbl_SM_Analysis	
	
--21	Calculate the average sales value per transaction.	AVG

	Select Convert(Decimal(18,2),AVG(Sales)) as Avg_Sale 
	from tbl_SM_Analysis

--22	Find the highest and lowest transaction amount.	MAX, MIN

	Select Convert(Decimal(18,2),Min(Sales)) as Min_amt,
	Convert(Decimal(18,2),Max(Sales)) as Max_amt
	from tbl_SM_Analysis

--23	Calculate the total gross income.	SUM

	Select Convert(Decimal(18,2),sum(Gross_Income)) as Total_Gross_Income
	From tbl_SM_Analysis

--24	Calculate the average customer rating.	AVG

	Select Convert(Decimal(18,2),AVG(Rating)) as Avg_rating
	from tbl_SM_Analysis

--25	Find the total Cost of Goods Sold (COGS).
	
	Select Convert(Decimal(18,2),sum(COGS)) as Total_COGS
	from tbl_SM_Analysis