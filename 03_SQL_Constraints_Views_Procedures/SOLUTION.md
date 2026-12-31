# Lab 03 – Sample answers

```sql
CREATE VIEW ActiveProducts AS
SELECT ProductId,ProductName,Category,UnitPrice
FROM Products WHERE IsActive=1;
GO

CREATE PROCEDURE GetProductsByCategory
    @Category NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ProductId,ProductName,UnitPrice
    FROM Products
    WHERE Category=@Category AND IsActive=1;
END;
GO

EXEC GetProductsByCategory @Category='Accessories';
```
