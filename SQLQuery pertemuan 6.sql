DECLARE @TaxRate DECIMAL(4,2) = 0.10; 
DECLARE @BasePrice MONEY = 5000; 
SELECT @BasePrice * (1 + @TaxRate) AS TotalPrice; 

DECLARE @ProductName NVARCHAR(50); 
SELECT @ProductName = Name FROM Production.Product WHERE ProductID = 
707; 
PRINT 'Produk yang dicari adalah: ' + @ProductName; 

UPDATE Production.Product SET ListPrice = ListPrice * 1.1 WHERE 
ProductID = 707; 
PRINT 'Jumlah baris yang berubah: ' + CAST(@@ROWCOUNT AS VARCHAR); 

DECLARE @TopCustomer TABLE (CustomerID INT, TotalDue MONEY); 
INSERT INTO @TopCustomer 
SELECT TOP 5 CustomerID, TotalDue FROM Sales.SalesOrderHeader ORDER 
BY TotalDue DESC; 
SELECT * FROM @TopCustomer; 

DECLARE @Total MONEY, @Count INT, @Avg MONEY; 
SELECT @Total = SUM(TotalDue), @Count = COUNT(*) FROM 
Sales.SalesOrderHeader;
SET @Avg = @Total / @Count; 
SELECT @Avg AS AverageSales; 

SELECT TOP 5 SalesOrderNumber, 
'ADV-2023-' + RIGHT(SalesOrderNumber, 4) AS CustomID 
FROM Sales.SalesOrderHeader; 

SELECT Name, UPPER(Name) AS UpperName, LEFT(Name, 3) AS ShortCode 
FROM Production.Product; 

SELECT Name, CHARINDEX(' ', Name) AS SpacePosition 
FROM Production.Product; 

SELECT Name, REPLACE(REPLACE(Name, 'a', '*'), 'i', '*') AS MaskedName 
FROM Production.Product; 

SELECT OrderDate, CONVERT(VARCHAR, OrderDate, 103) AS UKFormat 
FROM Sales.SalesOrderHeader; 

SELECT SalesOrderID, DATEDIFF(DAY, OrderDate, GETDATE()) AS 
DaysSinceOrder 
FROM Sales.SalesOrderHeader; 

SELECT OrderDate, DATEADD(DAY, 3, OrderDate) AS EstDelivery 
FROM Sales.SalesOrderHeader; 

SELECT OrderDate, DATENAME(MONTH, OrderDate) AS MonthName, 
YEAR(OrderDate) AS OrderYear 
FROM Sales.SalesOrderHeader;

SELECT SalesOrderID, OrderDate 
FROM Sales.SalesOrderHeader 
WHERE DAY(OrderDate) = 1;

SELECT SalesOrderID, DueDate, ShipDate, 
CASE WHEN ShipDate > DueDate THEN 'LATE' ELSE 'ON TIME' END AS 
Status 
FROM Sales.SalesOrderHeader; 

DECLARE @Stock INT; 
SELECT @Stock = SUM(Quantity) FROM Production.ProductInventory WHERE 
ProductID = 707; 
IF @Stock > 0 
PRINT 'Available: ' + CAST(@Stock AS VARCHAR); 
ELSE 
PRINT 'Out of Stock'; 

IF EXISTS(SELECT 1 FROM Sales.SalesOrderHeader WHERE SalesOrderID = 
99999) 
BEGIN 
DELETE FROM Sales.SalesOrderHeader WHERE SalesOrderID = 99999; 
PRINT 'Deleted'; 
END 
ELSE 
BEGIN 
PRINT 'Data not found'; 
END 

DECLARE @ShowPrice BIT = 0; -- Ubah ke 1 untuk melihat harga 
IF @ShowPrice = 1 
SELECT Name, ListPrice FROM Production.Product; 
ELSE 
SELECT Name, 'Hidden' as ListPrice FROM Production.Product; 

DECLARE @Counter INT = 1; 
WHILE @Counter <= 5 
BEGIN 
PRINT 'Nomor: ' + CAST(@Counter AS VARCHAR); 
SET @Counter = @Counter + 1; 
END 

DECLARE @LogTable TABLE (LogID INT, Msg VARCHAR(100)); 
DECLARE @i INT = 1; 
WHILE @i <= 5 
BEGIN 
INSERT INTO @LogTable VALUES (@i, 'Log Entry ' + CAST(@i AS 
VARCHAR)); 
SET @i = @i + 1; 
END 
SELECT * FROM @LogTable; 

DECLARE @c INT = 1; 
WHILE @c <= 10 
BEGIN 
IF @c = 7 BREAK; 
PRINT @c; 
SET @c = @c + 1; 
END 

DECLARE @n INT = 0; 
WHILE @n < 10 
BEGIN 
SET @n = @n + 1; 
IF @n % 2 = 0 CONTINUE; -- Skip genap 
PRINT @n; 
END 

DECLARE @SalesAmount MONEY = 7500; 
DECLARE @Category VARCHAR(20); 
IF @SalesAmount > 10000 
SET @Category = 'Platinum'; 
ELSE 
IF @SalesAmount > 5000 
SET @Category = 'Gold'; 
ELSE 
SET @Category = 'Silver'; 
PRINT @Category; 

BEGIN TRY 
SELECT 10 / 0; 
END TRY 
BEGIN CATCH 
PRINT 'Terjadi Error!'; 
END CATCH 

BEGIN TRY 
SELECT 10 / 0; 
END TRY 

BEGIN CATCH 
SELECT 
ERROR_NUMBER() AS ErrorNumber, 
ERROR_MESSAGE() AS ErrorMessage, 
ERROR_LINE() AS ErrorLine; 
END CATCH 

BEGIN TRY 
BEGIN TRANSACTION -- Asumsi ProductID 1 sudah ada 
INSERT INTO Production.Product (ProductID, Name) VALUES (1, 
'Duplicate'); 
COMMIT TRANSACTION 
END TRY 
BEGIN CATCH 
IF @@TRANCOUNT > 0 
ROLLBACK TRANSACTION; 
PRINT 'Insert Gagal: ' + ERROR_MESSAGE(); 
END CATCH 

DECLARE @InputTotal MONEY = -50; 
BEGIN TRY 
IF @InputTotal < 0 
THROW 50001, 'Total tidak boleh negatif', 1; -- Lanjut proses insert 
END TRY 
BEGIN CATCH 
PRINT ERROR_MESSAGE(); 
END CATCH 

-- Cara Lama (Akan error fatal tanpa try catch) 
-- SELECT CAST('ABC' AS INT); 
-- Cara Baru (Safe) 
SELECT TRY_CAST('ABC' AS INT) AS Result; 
-- Returns NULL 

DECLARE @ID INT = 1; 
WHILE @ID <= 3 
BEGIN 
BEGIN TRY 
IF @ID = 2 SELECT 1/0; -- Simulasi Error 
PRINT 'Proses ID ' + CAST(@ID AS VARCHAR) + ' Sukses.'; 
END TRY 
BEGIN CATCH 
PRINT 'Proses ID ' + CAST(@ID AS VARCHAR) + ' Gagal: ' + 
ERROR_MESSAGE(); 
END CATCH 
SET @ID = @ID + 1; 
END 