USE OnlineRetail_DW;

--*********

--	Analysing 

--*********


--**  Top 10 Countries by Sales, Quantity and Percentage share

--WITH cte_top10_countries AS (
--	SELECT
--		c.CountryName,
--		SUM(f.Price * Quantity) as 'Total Revenue',
--		SUM(Quantity) as 'Total Quantity'
--	FROM FactSales f
--	INNER JOIN DimCountry c
--		ON f.CountryKey = c.CountryKey
--	GROUP BY c.CountryName
--)

--SELECT
--	TOP 10
--	CountryName,
--	[Total Quantity],
--	[Total Revenue],
--	ROUND([Total Revenue] * 100.0 / SUM([Total Revenue]) OVER(), 2) as 'Revenue %'
--FROM cte_top10_countries 
--ORDER BY [Total Revenue] DESC

--**
------------------------------------------

--**  Revenue throughout each year
	
--WITH cte_over_year AS (

--	SELECT
--		d.Year as 'Year',
--		d.Month as 'MonthNumber',
--		d.MonthName as 'Month',
--		SUM(f.Price * f.Quantity) as 'Total Revenue'
--	FROM FactSales f
--	INNER JOIN DimDate d
--		ON f.DateKey = d.DateKey
--	GROUP BY d.Year, d.Month, d.MonthName
--)

--SELECT
--	Year,
--	Month,
--	[Total Revenue],
--	SUM([Total Revenue]) OVER(PARTITION BY Year ORDER BY MonthNumber) as 'Running Total'
--FROM cte_over_year
--ORDER BY Year, MonthNumber

--**

------------------------------------------

--** Top 15 best-selling products

--SELECT
--	TOP 15
--	p.ProductName,
--	SUM(f.Quantity * f.Price) as 'TotalSales'
--FROM FactSales f
--INNER JOIN DimProduct p
--	ON f.ProductKey = p.ProductKey
--GROUP BY p.ProductName
--ORDER BY TotalSales DESC

--**
------------------------------------------

--** Top 3 products in each country



SELECT
	top3.CountryName,
	top3.ProductName,
	top3.TotalSales,
	top3.rn_top3
FROM (
	SELECT
		countr_sales.CountryName,
		countr_sales.ProductName,
		countr_sales.TotalSales,
		ROW_NUMBER() OVER(PARTITION BY countr_sales.CountryName, countr_sales.ProductName
						  ORDER BY countr_sales.TotalSales DESC
						  ) as 'rn_top3'
	FROM (
		SELECT
			c.CountryName,
			p.ProductName,
			SUM(f.Price * f.Quantity) as 'TotalSales'
		FROM FactSales f
		INNER JOIN DimCountry c
			ON f.CountryKey = c.CountryKey
		INNER JOIN DimProduct p
			ON f.CountryKey = p.ProductKey
		GROUP BY c.CountryName, p.ProductName
	) as countr_sales
) as top3
WHERE top3.rn_top3 < 3



--**
------------------------------------------
