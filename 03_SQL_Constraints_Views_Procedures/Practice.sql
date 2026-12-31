USE HclPracticeDb;
GO
CREATE TABLE Products
(
    ProductId INT IDENTITY PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    SKU NVARCHAR(30) NOT NULL UNIQUE,
    Category NVARCHAR(50) NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    IsActive BIT NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT 1
);
INSERT INTO Products(ProductName,SKU,Category,UnitPrice)
VALUES ('Keyboard','KB101','Accessories',1200),
       ('Monitor','MN201','Display',8500),
       ('Mouse','MS301','Accessories',650);

-- TODO 1: Create a view named ActiveProducts.
-- TODO 2: Create a stored procedure named GetProductsByCategory.
-- TODO 3: Execute the procedure for Accessories.
