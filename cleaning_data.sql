use OnlineRetail_DW;

--** Inserting raw data into staging table
--SELECT
--	*
--INTO stg_retail_transactions
--FROM raw_retail_transactions
--**


--** EDA

--SELECT
--	Quantity
--FROM stg_retail_transactions
--WHERE Quantity LIKE '-%'

--SELECT
--	*
--FROM stg_retail_transactions
--WHERE ProductName IS NULL

--SELECT	
--	*
--FROM stg_retail_transactions
--WHERE Price = '0.0'

--SELECT
--	DISTINCT(Country) as 'country'
--FROM stg_retail_transactions


--SELECT
--	ProductName as 'product',
--	COUNT(ProductName) as 'product_count'
--FROM stg_retail_transactions
--GROUP BY ProductName

--Customer count
--SELECT
--	srt.CustomerID as 'customer ID',
--	COUNT(*) as 'customer count'
--FROM stg_retail_transactions srt
--WHERE srt.CustomerID IS NOT NULL
--GROUP BY srt.CustomerID
--ORDER BY srt.CustomerID

--SELECT
--	*
--FROM stg_retail_transactions 
--WHERE CustomerID IS NULL

--SELECT
--	*
--FROM stg_retail_transactions 
--WHERE ProductName IS NULL AND CustomerID IS NULL AND Price = '0.0'

--SELECT
--	*
--FROM stg_retail_transactions
--WHERE Price = '0.0'

----SELECT
----	srt.*
----FROM stg_retail_transactions srt
----WHERE srt.Country <> 'United Kingdom' AND ProductName = 'ROUND SNACK BOXES SET OF 4 FRUITS '

----SELECT
----DISTINCT(rt.StockCode)
----FROM stg_retail_transactions rt
----ORDER BY rt.StockCode desc

--**

--*********** Cleaning and Standardizing columns
WITH trimmed_columns AS (
	SELECT
		Invoice,
		TRIM(StockCode) as 'StockCode',
		TRIM(ProductName) as 'ProductName',
		Quantity,
		InvoiceDate,
		Price,
		CustomerID,
		Country
	FROM stg_retail_transactions
),
filtered_retail AS
(
	SELECT
		*
	FROM trimmed_columns
	WHERE ProductName IS NOT NULL
      AND ProductName <> ''
      AND ProductName COLLATE Latin1_General_100_CS_AS = UPPER(ProductName)
      AND NOT (CustomerID IS NULL AND CAST(Price AS DECIMAL(10,2)) = 0)
),
country_cleaned AS(
	SELECT
		*,
		CASE
			WHEN fr.Country = 'RSA' THEN 'South Africa'
			WHEN fr.Country = 'EIRE' THEN 'Ireland'
			WHEN fr.Country = 'Unspecified' THEN 'Unknown'
			WHEN fr.Country = 'European Community' THEN 'Non Country'
		ELSE fr.Country
	END as CountryCleaned
FROM filtered_retail fr
),
customer_cleaned AS (
	SELECT
		*,
		LEFT(CustomerID, CHARINDEX('.', CustomerID) - 1) as 'CustomerIdCleaned'
	FROM country_cleaned
),
invoice_cancel_flag AS(
	SELECT
		*,
		CASE 
			WHEN LEFT(Invoice, 1) = 'C' THEN 1
			ELSE 0
		END AS 'IsCancelled',
		CASE
			WHEN LEFT(Invoice, 1) = 'C' THEN SUBSTRING(Invoice, 2, LEN(Invoice))
			ELSE Invoice
		END AS InvoiceCleaned
	FROM customer_cleaned
),
stock_code_cleaned AS (
	SELECT
		*,
		UPPER(StockCode) as 'StockCodeCleaned'
	FROM invoice_cancel_flag
	WHERE StockCode NOT LIKE '[a-zA-Z]%'
),
data_type_changed AS (
	SELECT
		TRY_CAST(InvoiceCleaned AS INT) AS 'Invoice',
		StockCodeCleaned AS 'StockCode',
		TRY_CAST(IsCancelled AS BIT) AS 'IsCancelled',
		TRY_CAST(ProductName AS NVARCHAR(100)) AS 'ProductName',
		TRY_CAST(Quantity AS INT) AS 'Quantity',
		TRY_CAST(InvoiceDate AS DATETIME) AS 'InvoiceDate',
		TRY_CAST(Price AS DECIMAL(6,2)) AS 'Price',
		TRY_CAST(CustomerIdCleaned AS INT) AS 'CustomerID',
		CountryCleaned AS 'Country'
	FROM stock_code_cleaned
)
SELECT
	Invoice,
	StockCode,
	IsCancelled,
	ProductName,
	Quantity,
	InvoiceDate,
	Price,
	CustomerID,
	Country
FROM data_type_changed

--*********Inserting cleaned data 
--SELECT
--	*
--INTO retail_cleaned
--FROM data_type_changed
--*********






--SELECT Invoice, StockCode, Quantity, InvoiceDate, Price, CustomerID, COUNT(*) AS cnt
--FROM data_type_changed
--GROUP BY Invoice, StockCode, Quantity, InvoiceDate, Price, CustomerID
--HAVING COUNT(*) > 1

--SELECT
--	StockCode,
--	ProductName
--FROM DimProduct_test
--WHERE StockCode IN ('10133', '10134', '10135') 
--GROUP BY StockCode, ProductName
--ORDER BY StockCode, ProductName


--SELECT StockCode, ProductName
--FROM DimProduct_test
--WHERE ProductName IN (
--    SELECT ProductName
--    FROM DimProduct_test
--    GROUP BY ProductName
--    HAVING COUNT(*) > 1
--)AND StockCode IN ('10133', '10134', '10135') 
--ORDER BY ProductName, StockCode


--SELECT
--	StockCode,
--	ProductName
--FROM data_type_changed
--GROUP BY StockCode, ProductName
--ORDER BY StockCode


--15058A
--15058B
--SELECT
--	Invoice
--FROM dbo.Test


--SELECT 
--		StockCode, 
--		MIN(Price) AS min_price, 
--		MAX(Price) AS max_price, 
--		COUNT(*) AS cnt, 
--		SUM(Quantity) AS total_qty
--FROM data_type_changed
--WHERE StockCode IN ('10133', '10134', '10135')
--GROUP BY StockCode

--**

--SELECT
--	 *
--FROM StockCode_Cleaned
--WHERE StockCodeCleaned LIKE 'DCGS%'


--SELECT
--	*
--FROM stg_retail_transactions
--WHERE ProductName COLLATE Latin1_General_100_CS_AS = LOWER(ProductName)



--WHERE NOT (ProductName IS NULL AND 
--			   CustomerID IS NULL AND    
--			   Price = '0.0') AND
--			   CustomerID IS NULL AND Price = '0.0' AND
--			   ProductName COLLATE Latin1_General_100_CS_AS = UPPER(ProductName)
--WHERE NOT Price = '0.0' AND CustomerID IS NULL