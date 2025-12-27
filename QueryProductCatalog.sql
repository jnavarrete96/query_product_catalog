-- tabla categoría
CREATE TABLE Categories (
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255) NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Categories_IsActive DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Categories_CreatedAt DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL CONSTRAINT DF_Categories_UpdatedAt DEFAULT SYSDATETIME()
);
GO

-- Índice único para nombre de categoría
CREATE UNIQUE INDEX UX_Categories_Name
ON Categories (Name);
GO

-- Índice por estado
CREATE INDEX IX_Categories_IsActive
ON Categories (IsActive);
GO

-- tabla productos
CREATE TABLE Products (
    ProductId BIGINT IDENTITY(1,1) PRIMARY KEY,
    CategoryId INT NOT NULL,
    Name NVARCHAR(150) NOT NULL,
    Description NVARCHAR(500) NULL,
    Sku NVARCHAR(50) NULL,
    Price DECIMAL(18,2) NOT NULL,
    Stock INT NOT NULL CONSTRAINT DF_Products_Stock DEFAULT 0,
    IsActive BIT NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Products_CreatedAt DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL CONSTRAINT DF_Products_UpdatedAt DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);
GO

-- Precio mayor a 0
ALTER TABLE Products
ADD CONSTRAINT CK_Products_Price CHECK (Price > 0);
GO

-- SKU único si se usa
CREATE UNIQUE INDEX UX_Products_Sku
ON Products (Sku)
WHERE Sku IS NOT NULL;
GO

CREATE INDEX IX_Products_Name
ON Products (Name);
GO

CREATE INDEX IX_Products_CategoryId
ON Products (CategoryId);
GO

CREATE INDEX IX_Products_Price
ON Products (Price);
GO

CREATE INDEX IX_Products_IsActive
ON Products (IsActive);
GO

CREATE INDEX IX_Products_CreatedAt
ON Products (CreatedAt);
GO

-- Índice compuesto para el listado principal
CREATE INDEX IX_Products_List
ON Products (IsActive, CategoryId, Price, CreatedAt)
INCLUDE (Name, Stock);
GO
