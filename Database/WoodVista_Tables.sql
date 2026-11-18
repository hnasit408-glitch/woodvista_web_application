-- ============================================================
-- WoodVista - Database Table Creation Script
-- All tables for the WoodVista Web Application
-- Run this script in SQL Server Management Studio (SSMS)
-- ============================================================

-- ============================================================
-- 1. USERS TABLE
--    Used by: Register.aspx, Login.aspx, Profile.aspx, EditProfile.aspx
-- ============================================================
CREATE TABLE Users (
    UserId        INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100)  NOT NULL,
    Email         NVARCHAR(150)  NOT NULL UNIQUE,
    PasswordHash  NVARCHAR(255)  NOT NULL,
    Phone         NVARCHAR(15)   NULL,
    Address       NVARCHAR(300)  NULL,
    ProfileImage  NVARCHAR(255)  NULL,
    CreatedAt     DATETIME       NOT NULL DEFAULT GETDATE(),
    UpdatedAt     DATETIME       NULL
);
GO

-- ============================================================
-- 2. CATEGORIES TABLE
--    Used by: Categories.aspx
-- ============================================================
CREATE TABLE Categories (
    CategoryId    INT IDENTITY(1,1) PRIMARY KEY,
    Name          NVARCHAR(100)  NOT NULL,
    Description   NVARCHAR(500)  NULL,
    ImageUrl      NVARCHAR(255)  NULL,
    CreatedAt     DATETIME       NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- 3. PRODUCTS TABLE
--    Used by: Products.aspx, ProductDetails.aspx, Search.aspx
-- ============================================================
CREATE TABLE Products (
    ProductId     INT IDENTITY(1,1) PRIMARY KEY,
    CategoryId    INT            NULL,
    Name          NVARCHAR(150)  NOT NULL,
    Description   NVARCHAR(1000) NULL,
    Specification NVARCHAR(200)  NULL,
    Price         DECIMAL(10,2)  NOT NULL,
    ImageUrl      NVARCHAR(255)  NULL,
    Stock         INT            NOT NULL DEFAULT 0,
    CreatedAt     DATETIME       NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);
GO

-- ============================================================
-- 4. CART TABLE
--    Used by: Cart.aspx
-- ============================================================
CREATE TABLE Cart (
    CartId        INT IDENTITY(1,1) PRIMARY KEY,
    UserId        INT            NOT NULL,
    ProductId     INT            NOT NULL,
    Quantity      INT            NOT NULL DEFAULT 1,
    AddedAt       DATETIME       NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Cart_Users
        FOREIGN KEY (UserId) REFERENCES Users(UserId),

    CONSTRAINT FK_Cart_Products
        FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 5. WISHLIST TABLE
--    Used by: Wishlist.aspx
-- ============================================================
CREATE TABLE Wishlist (
    WishlistId    INT IDENTITY(1,1) PRIMARY KEY,
    UserId        INT            NOT NULL,
    ProductId     INT            NOT NULL,
    AddedAt       DATETIME       NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Wishlist_Users
        FOREIGN KEY (UserId) REFERENCES Users(UserId),

    CONSTRAINT FK_Wishlist_Products
        FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 6. ORDERS TABLE
--    Used by: Checkout.aspx, OrderConfirmation.aspx
-- ============================================================
CREATE TABLE Orders (
    OrderId         INT IDENTITY(1,1) PRIMARY KEY,
    UserId          INT             NULL,
    OrderNumber     NVARCHAR(50)    NOT NULL UNIQUE,

    -- Shipping Address
    FirstName       NVARCHAR(50)    NOT NULL,
    LastName        NVARCHAR(50)    NOT NULL,
    ShippingAddress NVARCHAR(200)   NOT NULL,
    City            NVARCHAR(100)   NOT NULL,
    ZipCode         NVARCHAR(10)    NOT NULL,

    -- Payment
    PaymentMethod   NVARCHAR(50)    NOT NULL DEFAULT 'Cash on Delivery',

    -- Amounts
    Subtotal        DECIMAL(10,2)   NOT NULL,
    ShippingCharge  DECIMAL(10,2)   NOT NULL DEFAULT 0,
    Tax             DECIMAL(10,2)   NOT NULL DEFAULT 0,
    TotalAmount     DECIMAL(10,2)   NOT NULL,

    -- Status
    Status          NVARCHAR(50)    NOT NULL DEFAULT 'Pending',

    CreatedAt       DATETIME        NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Orders_Users
        FOREIGN KEY (UserId) REFERENCES Users(UserId)
);
GO

-- ============================================================
-- 7. ORDER ITEMS TABLE
--    Used by: Checkout.aspx, OrderConfirmation.aspx
-- ============================================================
CREATE TABLE OrderItems (
    OrderItemId   INT IDENTITY(1,1) PRIMARY KEY,
    OrderId       INT            NOT NULL,
    ProductId     INT            NULL,
    ProductName   NVARCHAR(150)  NOT NULL,
    Quantity      INT            NOT NULL,
    UnitPrice     DECIMAL(10,2)  NOT NULL,
    TotalPrice    DECIMAL(10,2)  NOT NULL,

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 8. CONTACT MESSAGES TABLE
--    Used by: Contact.aspx
-- ============================================================
CREATE TABLE ContactMessages (
    MessageId     INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100)  NOT NULL,
    Email         NVARCHAR(150)  NOT NULL,
    Message       NVARCHAR(2000) NOT NULL,
    SubmittedAt   DATETIME       NOT NULL DEFAULT GETDATE(),
    IsRead        BIT            NOT NULL DEFAULT 0
);
GO

-- ============================================================
-- SAMPLE DATA (Optional - for testing)
-- ============================================================

-- Insert Categories
INSERT INTO Categories (Name, Description, ImageUrl) VALUES
('Plywood',           'Durable and versatile engineered wood for structural and interior applications.',         'Images/white-oak-product.jpg'),
('Laminates',         'Decorative surface finishes offering a wide range of colors and textures for furniture.', 'Images/matte-black-hpl.jpg'),
('MDF',               'Medium Density Fiberboard, ideal for precision routing and smooth painted finishes.',     'Images/baltic-birch.jpg'),
('Interior Materials','Veneers, edge banding, and specialized hardware for comprehensive interior solutions.',   'Images/teak-veneer-main.jpg');
GO

-- Insert Products
INSERT INTO Products (CategoryId, Name, Description, Specification, Price, ImageUrl, Stock) VALUES
(1, 'Baltic Birch Plywood',   'High quality birch plywood for furniture and cabinetry.',   '18mm x 4ft x 8ft',              85.00,  'Images/baltic-birch-product.jpg',    50),
(2, 'Dark Walnut Laminate',   'Premium dark walnut matte finish laminate sheet.',          'Matte Finish - 1mm',            45.00,  'Images/dark-walnut-product.jpg',     100),
(1, 'Premium Marine Plywood', 'Waterproof marine grade plywood for outdoor applications.', 'Waterproof - 12mm',            120.00,  'Images/marine-plywood-product.jpg',  30),
(2, 'White Oak Textured',     'Embossed white oak laminate with natural grain feel.',      'Embossed Laminate',             55.00,  'Images/white-oak-product.jpg',       75),
(2, 'Matte Black HPL',        'High pressure laminate in sleek matte black finish.',       'High Pressure Laminate - 1mm', 55.00,  'Images/matte-black-hpl.jpg',         60),
(4, 'Premium Oak Veneer',     'Natural grain oak veneer sheet for premium interiors.',     'Natural Grain - 0.5mm',        125.00,  'Images/white-oak.jpg',               40);
GO

-- ============================================================
-- END OF SCRIPT
-- ============================================================
