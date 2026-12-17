USE OnlineRetail_DW

--** Designing Star Schema **--

--*Dimension: DimCountry

--CREATE TABLE DimCountry 
--(
--	CountryKey INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
--	CountryName VARCHAR(50) NOT NULL
--)

--INSERT INTO DimCountry(CountryName)
--SELECT
--	DISTINCT Country
--FROM retail_cleaned

--SELECT
--	*
--FROM DimCountry


--*Dimension: DimProduct

--CREATE TABLE DimProduct
--(
--	ProductKey INT IDENTITY(1,1) PRIMARY KEY,
--	StockCode VARCHAR(20) NOT NULL UNIQUE,
--	ProductName NVARCHAR(200) NOT NULL
--)

--INSERT INTO DimProduct(StockCode, ProductName)
--SELECT
--	x.StockCode,
--	x.ProductName
--FROM (
--	SELECT
--		StockCode,
--		ProductName,
--		ROW_NUMBER() OVER(PARTITION BY StockCode ORDER BY COUNT(*) DESC) as 'rn_cnt'
--	FROM retail_cleaned
--	GROUP BY StockCode, ProductName
--) x
--WHERE x.rn_cnt = 1

--SELECT
--	*
--FROM DimProduct


--*Dimension: DimDate

--CREATE TABLE DimDate
--(
--	DateKey INT NOT NULL PRIMARY KEY,
--	Date DATE NOT NULL,
--	Year INT NOT NULL,
--	Quarter TINYINT NOT NULL,
--	Month TINYINT NOT NULL,
--	MonthName VARCHAR(10) NOT NULL,
--	Day TINYINT NOT NULL,
--	DayName VARCHAR(10) NOT NULL
--)

--WITH cte_dates AS (
--	SELECT CAST('2009-01-01' AS DATE) AS d
--	UNION ALL
--	SELECT DATEADD(DAY, 1, d)
--	FROM cte_dates
--	WHERE d < '2011-12-31'
--)

--INSERT INTO DimDate (DateKey, Date, Year, Quarter, Month, MonthName, Day, DayName)
--SELECT
--	CAST(CONVERT(CHAR(8), d, 112) AS INT) AS DateKey,
--	d AS Date,
--	YEAR(d) AS Year,
--	DATEPART(QUARTER, d) AS Quarter,
--	MONTH(d) AS Month,
--	DATENAME(MONTH, d) AS MonthName,
--	DAY(d) AS Day,
--	DATENAME(WEEKDAY, d) as DayName
--FROM cte_dates
--OPTION (MAXRECURSION 0);



--*Fact: FactSales

-- Inserting data to Fact table
--SELECT
--	r.Invoice,
--	d.DateKey,
--	p.ProductKey,
--	r.CustomerID,
--	r.Quantity,
--	r.Price,
--	c.CountryKey,
--	r.IsCancelled
--INTO FactSales
--FROM retail_cleaned r
--INNER JOIN DimCountry c 
--	ON r.Country = c.CountryName
--INNER JOIN DimProduct p 
--	ON r.StockCode = p.StockCode
--INNER JOIN DimDate d
--	ON CAST(r.InvoiceDate AS DATE) = d.Date


--Adding foreign keys in table FactSales

--DimCountry(CountryKey)
--ALTER TABLE FactSales
--ADD CONSTRAINT FK_FactSales_Country
--FOREIGN KEY (CountryKey) REFERENCES DimCountry(CountryKey)

--DimProduct(ProductKey)
--ALTER TABLE FactSales
--ADD CONSTRAINT FK_FactSales_Porduct
--FOREIGN KEY (ProductKey) REFERENCES DimProduct(ProductKey)

--DimDate(DateKey)
--ALTER TABLE FactSales
--ADD CONSTRAINT FK_FactSales_Date
--FOREIGN KEY (DateKey) REFERENCES DimDate(DateKey)

--SELECT
--	*
--FROM FactSales f
--INNER JOIN DimCountry d
--	ON f.CountryKey = d.CountryKey

--exec sp_help 'FactSales'





