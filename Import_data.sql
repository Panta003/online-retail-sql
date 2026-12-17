--USE OnlineRetail_DW

--**Creating table retail transactions
--CREATE TABLE raw_retail_transactions
--(
--	Invoice VARCHAR(20),
--	StockCode VARCHAR(100),
--	ProductName VARCHAR(100),
--	Quantity VARCHAR(10),
--	InvoiceDate VARCHAR(20),
--	Price VARCHAR(10),
--	CustomerID VARCHAR(10),
--	Country VARCHAR(50)
--)

--**Bulk insert
----BULK INSERT raw_retail_transactions
----FROM 'C:\Online_Retail_DW_Project\data\online_retail_II.csv'
----WITH(
----	FORMAT = 'CSV',
----    FIRSTROW = 2,
----    FIELDQUOTE = '"',
----    ROWTERMINATOR = '0x0a',
----    TABLOCK
----)


