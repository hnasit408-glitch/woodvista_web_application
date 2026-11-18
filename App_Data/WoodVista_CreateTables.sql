-- ============================================================
-- WoodVista - Table Creation Script
-- Database: woodvista.mdf
-- Pages: Login, Register, Profile, EditProfile, Products,
--        Categories, Cart, Wishlist, Checkout, 
--        OrderConfirmation, Contact
-- ============================================================

-- ============================================================
-- 1. USERS TABLE
--    Pages: Register.aspx, Login.aspx, 
--           Profile.aspx, EditProfile.aspx
-- ============================================================
CREATE TABLE Users (
    UserId       INT           IDENTITY(1,1)  PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    Email        NVARCHAR(150) NOT NULL UNIQUE,
    Password     NVARCHAR(255) NOT NULL,
    Phone        NVARCHAR(15)  NULL,
    Address      NVARCHAR(300) NULL,
    CreatedAt    DATETIME      NOT NULL DEFAULT GETDATE(),
    UpdatedAt    DATETIME      NULL
);
GO

-- ============================================================
-- 2. CATEGORIES TABLE
--    Pages: Categories.aspx
-- ============================================================
CREATE TABLE Categories (
    CategoryId   INT           IDENTITY(1,1) PRIMARY KEY,
    Name         NVARCHAR(100) NOT NULL,
    Description  NVARCHAR(500) NULL,
    ImageUrl     NVARCHAR(255) NULL,
    CreatedAt    DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- 3. PRODUCTS TABLE
--    Pages: Products.aspx, ProductDetails.aspx, Search.aspx
--    Foreign Key: CategoryId → Categories
-- ============================================================
CREATE TABLE Products (
    ProductId     INT            IDENTITY(1,1) PRIMARY KEY,
    CategoryId    INT            NULL,
    Name          NVARCHAR(150)  NOT NULL,
    Description   NVARCHAR(1000) NULL,
    Specification NVARCHAR(200)  NULL,
    Price         DECIMAL(10,2)  NOT NULL,
    ImageUrl      NVARCHAR(255)  NULL,
    Stock         INT            NOT NULL DEFAULT 0,
    CreatedAt     DATETIME       NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryId)
        REFERENCES Categories(CategoryId)
);
GO

-- ============================================================
-- 4. CART TABLE
--    Pages: Cart.aspx
--    Foreign Keys: UserId → Users, ProductId → Products
-- ============================================================
CREATE TABLE Cart (
    CartId       INT      IDENTITY(1,1) PRIMARY KEY,
    UserId       INT      NOT NULL,
    ProductId    INT      NOT NULL,
    Quantity     INT      NOT NULL DEFAULT 1,
    AddedAt      DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Cart_Users
        FOREIGN KEY (UserId)
        REFERENCES Users(UserId),

    CONSTRAINT FK_Cart_Products
        FOREIGN KEY (ProductId)
        REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 5. WISHLIST TABLE
--    Pages: Wishlist.aspx
--    Foreign Keys: UserId → Users, ProductId → Products
-- ============================================================
CREATE TABLE Wishlist (
    WishlistId   INT      IDENTITY(1,1) PRIMARY KEY,
    UserId       INT      NOT NULL,
    ProductId    INT      NOT NULL,
    AddedAt      DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Wishlist_Users
        FOREIGN KEY (UserId)
        REFERENCES Users(UserId),

    CONSTRAINT FK_Wishlist_Products
        FOREIGN KEY (ProductId)
        REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 6. ORDERS TABLE
--    Pages: Checkout.aspx, OrderConfirmation.aspx
--    Foreign Key: UserId → Users
-- ============================================================
CREATE TABLE Orders (
    OrderId         INT            IDENTITY(1,1) PRIMARY KEY,
    UserId          INT            NULL,
    OrderNumber     NVARCHAR(50)   NOT NULL UNIQUE,

    -- Shipping Info (from Checkout form)
    FirstName       NVARCHAR(50)   NOT NULL,
    LastName        NVARCHAR(50)   NOT NULL,
    ShippingAddress NVARCHAR(200)  NOT NULL,
    City            NVARCHAR(100)  NOT NULL,
    ZipCode         NVARCHAR(10)   NOT NULL,

    -- Payment
    PaymentMethod   NVARCHAR(50)   NOT NULL DEFAULT 'Cash on Delivery',

    -- Amounts
    Subtotal        DECIMAL(10,2)  NOT NULL,
    ShippingCharge  DECIMAL(10,2)  NOT NULL DEFAULT 0,
    Tax             DECIMAL(10,2)  NOT NULL DEFAULT 0,
    TotalAmount     DECIMAL(10,2)  NOT NULL,

    -- Order Status
    Status          NVARCHAR(50)   NOT NULL DEFAULT 'Pending',
    CreatedAt       DATETIME       NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Orders_Users
        FOREIGN KEY (UserId)
        REFERENCES Users(UserId)
);
GO

-- ============================================================
-- 7. ORDER ITEMS TABLE
--    Pages: Checkout.aspx, OrderConfirmation.aspx
--    Foreign Keys: OrderId → Orders, ProductId → Products
-- ============================================================
CREATE TABLE OrderItems (
    OrderItemId  INT            IDENTITY(1,1) PRIMARY KEY,
    OrderId      INT            NOT NULL,
    ProductId    INT            NULL,
    ProductName  NVARCHAR(150)  NOT NULL,
    Quantity     INT            NOT NULL,
    UnitPrice    DECIMAL(10,2)  NOT NULL,
    TotalPrice   DECIMAL(10,2)  NOT NULL,

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderId)
        REFERENCES Orders(OrderId),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductId)
        REFERENCES Products(ProductId)
);
GO

-- ============================================================
-- 8. CONTACT MESSAGES TABLE
--    Pages: Contact.aspx
-- ============================================================
CREATE TABLE ContactMessages (
    MessageId    INT            IDENTITY(1,1) PRIMARY KEY,
    FullName     NVARCHAR(100)  NOT NULL,
    Email        NVARCHAR(150)  NOT NULL,
    Message      NVARCHAR(2000) NOT NULL,
    SubmittedAt  DATETIME       NOT NULL DEFAULT GETDATE(),
    IsRead       BIT            NOT NULL DEFAULT 0
);
GO

-- ============================================================
-- ALL 8 TABLES CREATED SUCCESSFULLY
-- ============================================================
