--DEDUPLICATE AND PRODUCE THE FINAL CLEANED TABLE

WITH Deduped AS (
  SELECT *,
     ROW_NUMBER() OVER (
        PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, price, Customer_ID, Country
        ORDER By (SELECT NULL)
    ) AS RowNum
  FROM dbo.RetailCombined
)
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
INTO dbo.RetailCleaned
FROM Deduped
WHERE RowNum=1;

SELECT * FROM dbo.RetailCleaned;