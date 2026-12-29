--Data quality checking

--11	Check whether any column contains NULL values.	IS NULL

SELECT MAX(CASE WHEN Invoice_ID IS NULL THEN 1 ELSE 0 END) AS Invoice_ID
, MAX(CASE WHEN Branch IS NULL THEN 1 ELSE 0 END) AS Branch
, MAX(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS City
, MAX(CASE WHEN Customer_type IS NULL THEN 1 ELSE 0 END) AS Customer_type
, MAX(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Gender
, MAX(CASE WHEN Product_line IS NULL THEN 1 ELSE 0 END) AS Product_line
, MAX(CASE WHEN Unit_price IS NULL THEN 1 ELSE 0 END) AS Unit_price
, MAX(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Quantity
, MAX(CASE WHEN Tax_5 IS NULL THEN 1 ELSE 0 END) AS Tax_5
, MAX(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Sales
, MAX(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Date
, MAX(CASE WHEN Time IS NULL THEN 1 ELSE 0 END) AS Time
, MAX(CASE WHEN Payment IS NULL THEN 1 ELSE 0 END) AS Payment
, MAX(CASE WHEN cogs IS NULL THEN 1 ELSE 0 END) AS cogs
, MAX(CASE WHEN gross_margin_percentage IS NULL THEN 1 ELSE 0 END) AS gross_margin_percentage
, MAX(CASE WHEN gross_income IS NULL THEN 1 ELSE 0 END) AS gross_income
, MAX(CASE WHEN Rating IS NULL THEN 1 ELSE 0 END) AS Rating 
FROM tbl_SM_Analysis;

--12	Find duplicate Invoice IDs.	GROUP BY, HAVING

	Select Invoice_id,Count(Invoice_id) as Count_INV_ID 
	from tbl_SM_Analysis
	Group by Invoice_id
	Having Count(Invoice_id) >1


--13	Find records where Quantity is less than or equal to zero.	WHERE

	Select * 
	from tbl_SM_Analysis
	where Quantity <=0

--14	Find records where Unit Price is less than or equal to zero.	WHERE

	Select * 
	from tbl_SM_Analysis
	where Unit_Price<=0

--15	Find records where Total is less than or equal to zero.	WHERE

	Select *
	from tbl_SM_Analysis
	Where Sales <=0

--16	Check whether there are any invalid Rating values.	WHERE

	Select * 
	from tbl_SM_Analysis
	where ISNUMERIC(Rating) = 0
	OR Rating < 0 OR Rating > 10

--17	Find the total number of unique Invoice IDs.

	Select Count(Distinct Invoice_ID)  as Unique_IDs
	from tbl_SM_Analysis

---------------------------------------------------------------------------------------------------------
