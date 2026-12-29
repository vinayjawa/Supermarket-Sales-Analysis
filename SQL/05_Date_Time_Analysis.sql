-----------------------------------------------------------------------------------------------------

--Date and time analysis

--48	Calculate total revenue for each date.	GROUP BY

	Select Date,Convert(Decimal(18,2),SUM(Sales)) as Total_Revenue
	from tbl_SM_Analysis
	Group by Date
	Order by Date

--49	Calculate monthly revenue.	YEAR, MONTH

	Select Year(Date) as Year
	,Datename(MONTH,Date) as Month
	,Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis
	Group by Year(Date),Datename(MONTH,Date),Month(DATE)
	Order by Year,Month(DATE)

--50	Find the month with the highest revenue.	GROUP BY, TOP

	Select Top 1 Year(Date) as Year
	,Datename(MONTH,Date) as Month
	,Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis
	Group by Year(Date),Datename(MONTH,Date),Month(DATE)
	Order by Total_Revenue Desc

--51	Find the day with the highest revenue.	DATENAME

	Select  top 1 Date 
	,Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis 
	Group by Date
	Order by Total_Revenue desc


--52	Calculate total revenue by day of the week.	DATENAME

	Select DATENAME(WEEKDAY,Date) as Day_name
	,Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis 
	Group by DATENAME(WEEKDAY,Date)
	Order by Total_Revenue desc

--53	Calculate total transactions by hour.	DATEPART

	Select Datepart(Hour,TIME) as Hour
	,Convert(Decimal(18,2),Count(DISTINCT Invoice_ID)) as Total_Revenue
	From tbl_SM_Analysis
	Group by Datepart(Hour,TIME)
	Order by Total_Revenue desc

--54	Find the busiest sales hour.	DATEPART, TOP

	Select Top 1 Datepart(Hour,TIME) as Hour
	,Convert(Decimal(18,2),Count(DISTINCT Invoice_ID)) as Total_Revenue
	From tbl_SM_Analysis
	Group by Datepart(Hour,TIME)
	Order by Total_Revenue desc
	
--55	Compare morning, afternoon and evening sales.	CASE

	Select (Case
				WHen Datepart(HOUR,TIME)<12 Then 'Morning'
				WHen Datepart(HOUR,TIME)>=12 and Datepart(HOUR,TIME)<16   Then 'Afternoon'
				Else 'Evening'
				End
			)  As TimeOfDay
	,Convert(Decimal(18,2),Sum(Sales)) as Total_Revenue
	from tbl_SM_Analysis
	Group by (Case
				WHen Datepart(HOUR,TIME)<12 Then 'Morning'
				WHen Datepart(HOUR,TIME)>=12 and Datepart(HOUR,TIME)<16   Then 'Afternoon'
				Else 'Evening'
				End
			)
	Order by Total_Revenue desc