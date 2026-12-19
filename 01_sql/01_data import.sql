
create database EcommerceCustomerAnalytics;


--CHECK ROW COUNT AFTER IMPORT

SELECT COUNT(*) AS Row_2009_2010 FROM dbo.[Year 2009-2010];
SELECT COUNT(*) AS Row_2010_2011 FROM dbo.[Year 2010-2011];



DROP TABLE IF EXISTS dbo.RetailCombined;


--  COMBINE BOTH YEARS AND CONVERT TYPES SAFELY

SELECT *
INTO dbo.RetailCombined
FROM
(
SELECT
      Invoice, StockCode, Description, Quantity,

      COALESCE(
           TRY_CONVERT(datetime2, InvoiceDate, 120),
           TRY_CONVERT(datetime2, InvoiceDate, 105)
      ) AS InvoiceDate,

      TRY_CONVERT(decimal(10,2), Price) AS Price,
      Customer_ID, Country, '2009-2010' AS SourceSheet

FROM dbo.[Year 2009-2010]

UNION ALL

SELECT
      Invoice, StockCode, Description, Quantity,

      COALESCE(
           TRY_CONVERT(datetime2, InvoiceDate, 120),
           TRY_CONVERT(datetime2, InvoiceDate, 105)
      ) AS InvoiceDate,

      TRY_CONVERT(decimal(10,2), Price) AS Price,
      Customer_ID, Country, '2010-2011' AS SourceSheet

FROM dbo.[Year 2010-2011]
) AS Combined;


--CONFIRM THE CONVERSION WORKED CORRECTLY

SELECT COUNT(*) AS total_Rows FROM dbo.Retailcombined;
SELECT COUNT(*) AS Failed_Dates FROM dbo.Retailcombined where invoicedate IS NULL;
SELECT COUNT(*) AS Failed_prices FROM dbo.Retailcombined where Price IS NULL;


--CHECK 1 - MISSING CUSTOMER ID
SELECT COUNT(*) AS Missing_CustomerID
FROM dbo.RetailCombined WHERE Customer_ID IS NULL;

--check 2 - NEGATIVE OR ZERO QUANTITY
SELECT COUNT(*) AS Negative_Qty
FROM dbo.RetailCombined WHERE Quantity <= 0;

SELECT * FROM dbo.RetailCombined;

--CHECK 3 - MISSING DESCRIPTION
SELECT COUNT(*) AS Missing_Description
FROM dbo.RetailCombined
WHERE Description IS NULL;

--CHECK 4 - EXACT DUPLICATE ROWS
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_Id, Country,
   COUNT(*) AS ExactDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, price, Customer_ID, Country
HAVING COUNT(*) >1;







