--Understanding data

--1. Display all records from the table.	SELECT

Select * from tbl_SM_Analysis

--2. Display only the first 10 records.	TOP

Select top 10 * from tbl_SM_Analysis

--3. Find the total number of records.	COUNT

Select Count(*) from tbl_SM_Analysis

--4. Find the total number of columns in the table.	INFORMATION_SCHEMA

Select  Count(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'tbl_SM_Analysis'
AND TABLE_SCHEMA = 'dbo';

--5. Display all distinct Branch values.	DISTINCT

Select Distinct Branch from tbl_SM_Analysis

--6. Display all distinct City values.	DISTINCT

Select Distinct City from tbl_SM_Analysis

--7. Display all distinct Product Line values.	DISTINCT

Select Distinct Product_line from tbl_SM_Analysis

--8. Display all distinct Payment methods.	DISTINCT

Select distinct Payment  from tbl_SM_Analysis

--9. Find the minimum and maximum Invoice Date.	MIN, MAX

Select Min(Date) as MIN_INV_DATE,
Max(Date) as MAX_INV_DATE
from tbl_SM_Analysis

--10. Find the minimum and maximum Rating.

Select Min(Rating) as MIN_Rating,
Max(Rating) as MAX_Rating
from tbl_SM_Analysis