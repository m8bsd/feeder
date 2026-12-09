DROP DATABASE IF EXISTS eCommerceDB;
CREATE DATABASE eCommerceDB;
USE eCommerceDB;

-- ===========================================
-- TABLE 1: Customers
-- ===========================================
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    JoinDate DATE
);

-- ===========================================
-- TABLE 2: Categories
-- ===========================================
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(50) NOT NULL
);

-- ===========================================
-- TABLE 3: Products
-- ===========================================
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- ===========================================
-- TABLE 4: Orders
-- ===========================================
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    OrderStatus VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ===========================================
-- TABLE 5: OrderItems
-- ===========================================
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Subtotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- ===========================================
-- TABLE 6: Payments
-- ===========================================
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentDate DATETIME,
    PaymentMode VARCHAR(30),
    Amount DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- ===========================================
-- TABLE 7: Reviews
-- ===========================================
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY AUTO_INCREMENT,
    ProductID INT,
    CustomerID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    ReviewDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ===========================================
-- INSERT DATA
-- ===========================================

-- CUSTOMERS
INSERT INTO Customers (CustomerID, FirstName, LastName, Gender, Email, City, JoinDate) VALUES
(1, 'Rajesh', 'Kulkarni', 'Male', 'rajesh@gmail.com', 'Mumbai', '2025-01-15'),
(2, 'Sneha', 'Pillai', 'Female', 'sneha@gmail.com', 'Chennai', '2025-02-10'),
(3, 'Anil', 'Rastogi', 'Male', 'anil@icloud.com', 'Delhi', '2025-03-05'),
(4, 'Divya', 'Verma', 'Female', 'divya@hotmail.com', 'Bengaluru', '2025-03-20'),
(5, 'Manish', 'Chauhan', 'Male', 'chauhan@gmail.com', 'Mumbai', '2025-04-12'),
(6, 'Pooja', 'Bhardwaj', 'Female', 'pooja@hotmail.com', 'Delhi', '2025-05-03'),
(7, 'Nitin', 'Ghosh', 'Male', 'nitin@icloud.com', 'Chennai', '2025-05-25'),
(8, 'Ritika', 'Verma', 'Female', 'verma@gmail.com', 'Kolkata', '2025-06-18'),
(9, 'Harish', 'Kashyap', 'Male', 'harish@icloud.com', 'Hyderabad', '2025-07-09'),
(10, 'Megha', 'Kulkarni', 'Female', 'megha@gmail.com', 'Hyderabad', '2025-08-02'),
(11, 'Vikas', 'Solanki', 'Male', 'vikas@gmail.com', 'Kolkata', '2025-08-25'),
(12, 'Kiran', 'Naidu', 'Male', 'kiran@gmail.com', 'Delhi', '2025-09-14'),
(13, 'Alok', 'Dwivedi', 'Male', 'alok@hotmail.com', 'Mumbai', '2025-10-06'),
(14, 'Tanvi', 'Ghosh', 'Female', 'tanvi@hotmail.com', 'Kolkata', '2025-11-01'),
(15, 'Deepak', 'Naidu', 'Male', 'deepak@gmail.com', 'Delhi', '2025-12-10');


-- CATEGORIES
INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Home Appliances'),
(4, 'Sports'),
(5, 'Accessories'),
(6, 'Books');

-- PRODUCTS
INSERT INTO Products (ProductID, ProductName, CategoryID, Price, Stock) VALUES
(101, 'Smartphone Z3', 1, 45000, 100),
(102, 'Laptop Air 13"', 1, 90000, 50),
(103, 'Tablet M10', 1, 40000, 30),
(104, 'Wireless Keyboard', 1, 1500, 150),
(105, 'Smartwatch Fit', 1, 5000, 80),
(106, 'Bookshelf', 2, 20000, 20),
(107, 'Dining Table', 2, 25000, 25),
(108, 'Refrigerator 300L', 3, 35000, 30),
(109, 'Washing Machine', 3, 25000, 25),
(110, 'Microwave Oven', 3, 15000, 50),
(111, 'Cricket Bat', 4, 2000, 100),
(112, 'Badminton Racket', 4, 1500, 200),
(113, 'Travel Backpack 30L', 5, 3000, 150),
(114, 'Leather Wallet', 5, 2500, 80),
(115, 'Cookbook: Indian Recipes', 6, 1200, 200);


-- ORDERS
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount, OrderStatus) VALUES
(1001, 1, '2025-01-15', 130000, 'Delivered'),
(1002, 2, '2025-02-10', 96000, 'Shipped'),
(1003, 3, '2025-03-05', 67400, 'Delivered'),
(1004, 4, '2025-03-20', 87500, 'Shipped'),
(1005, 5, '2025-04-08', 30000, 'Delivered'),
(1006, 6, '2025-04-25', 98000, 'Cancelled'),
(1007, 7, '2025-05-10', 96200, 'Delivered'),
(1008, 8, '2025-06-01', 109000, 'Delivered'),
(1009, 9, '2025-06-15', 57500, 'Delivered'),
(1010, 10, '2025-07-05',89000, 'Pending'),
(1011, 1, '2025-08-10', 175000, 'Delivered'),
(1012, 3, '2025-08-25', 24500, 'Delivered'),
(1013, 4, '2025-09-10', 46600, 'Pending'),
(1014, 5, '2025-09-25', 110000, 'Delivered'),
(1015, 6, '2025-10-15', 38000, 'Pending'),
(1016, 7, '2025-11-05', 10200, 'Delivered'),
(1017, 8, '2025-11-25', 90000, 'Delivered'),
(1018, 9, '2025-12-05', 125000, 'Shipped'),
(1019, 10, '2025-12-15', 63000, 'Delivered'),
(1020, 2, '2023-01-10', 54500, 'Delivered');


-- ORDER ITEMS
INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, Subtotal) VALUES
(1001, 101, 1, 45000, 45000),
(1001, 103, 2, 40000, 80000),
(1001, 105, 1, 5000, 5000),

(1002, 102, 1, 90000, 90000),
(1002, 104, 2, 1500, 3000),
(1002, 113, 1, 3000, 3000),

(1003, 106, 2, 20000, 40000),
(1003, 107, 1, 25000, 25000),
(1003, 115, 2, 1200, 2400),

(1004, 108, 2, 35000, 70000),
(1004, 110, 1, 15000, 15000),
(1004, 114, 1, 2500, 2500),

(1005, 109, 1, 25000, 25000),
(1005, 112, 2, 1500, 3000),
(1005, 111, 1, 2000, 2000),

(1006, 101, 1, 45000, 45000),
(1006, 107, 2, 25000, 50000),
(1006, 113, 1, 3000, 3000),

(1007, 102, 1, 90000, 90000),
(1007, 105, 1, 5000, 5000),
(1007, 115, 1, 1200, 1200),

(1008, 108, 3, 35000, 105000),
(1008, 104, 1, 1500, 1500),
(1008, 114, 1, 2500, 2500),

(1009, 109, 2, 25000, 50000),
(1009, 112, 1, 1500, 1500),
(1009, 113, 2, 3000, 6000),

(1010, 106, 3, 20000, 60000),
(1010, 107, 1, 25000, 25000),
(1010, 111, 2, 2000, 4000),

(1011, 101, 1, 45000, 45000),
(1011, 102, 1, 90000, 90000),
(1011, 103, 1, 40000, 40000),

(1012, 104, 3, 1500, 4500),
(1012, 105, 1, 5000, 5000),
(1012, 110, 1, 15000, 15000),

(1013, 106, 2, 20000, 40000),
(1013, 115, 3, 1200, 3600),
(1013, 112, 2, 1500, 3000),

(1014, 107, 2, 25000, 50000),
(1014, 108, 1, 35000, 35000),
(1014, 109, 1, 25000, 25000),

(1015, 110, 2, 15000, 30000),
(1015, 113, 1, 3000, 3000),
(1015, 114, 2, 2500, 5000),

(1016, 111, 3, 2000, 6000),
(1016, 112, 2, 1500, 3000),
(1016, 115, 1, 1200, 1200),

(1017, 101, 1, 45000, 45000),
(1017, 103, 1, 40000, 40000),
(1017, 105, 1, 5000, 5000),

(1018, 102, 1, 90000, 90000),
(1018, 106, 1, 20000, 20000),
(1018, 110, 1, 15000, 15000),

(1019, 104, 2, 1500, 3000),
(1019, 107, 1, 25000, 25000),
(1019, 108, 1, 35000, 35000),

(1020, 109, 2, 25000, 50000),
(1020, 111, 1, 2000, 2000),
(1020, 114, 1, 2500, 2500);



-- PAYMENTS

INSERT INTO Payments (OrderID, PaymentDate, PaymentMode, Amount) VALUES
(1001, '2025-01-15 10:30:00', 'Credit Card', 130000),
(1002, '2025-02-10 12:10:00', 'UPI', 96000),
(1003, '2025-03-05 15:00:00', 'Net Banking', 67400),
(1004, '2025-03-20 09:30:00', 'UPI', 87500),
(1005, '2025-04-08 11:45:00', 'Credit Card', 30000),
(1007, '2025-05-25 16:30:00', 'UPI', 96200),
(1008, '2025-06-01 13:10:00', 'UPI', 109000),
(1009, '2025-06-15 17:30:00', 'Net Banking', 57500),
(1010, '2025-07-05 10:00:00', 'UPI', 89000),
(1011, '2025-08-10 16:15:00', 'Credit Card', 175000),
(1012, '2025-08-25 18:00:00', 'UPI', 24500),
(1013, '2025-09-10 14:40:00', 'Credit Card', 46600),
(1014, '2025-09-25 19:00:00', 'UPI', 110000),
(1015, '2025-10-15 12:20:00', 'Credit Card', 38000),
(1016, '2025-11-05 11:00:00', 'UPI', 10200),
(1017, '2025-11-25 13:30:00', 'Net Banking', 90000),
(1018, '2025-12-05 09:00:00', 'Credit Card', 125000),
(1019, '2025-12-15 16:40:00', 'UPI', 63000),
(1020, '2023-01-10 10:50:00', 'Credit Card', 54500);


-- REVIEWS
INSERT INTO Reviews (ProductID, CustomerID, Rating, ReviewDate) VALUES
(101, 1, 5, '2025-01-18'),
(102, 2, 4, '2025-02-12'),
(103, 3, 5, '2025-03-07'),
(104, 5, 4, '2025-04-10'),
(105, 6, 5, '2025-04-30'),
(106, 7, 3, '2025-05-12'),
(107, 8, 4, '2025-06-02'),
(108, 9, 5, '2025-06-20'),
(109, 10, 4, '2025-07-08'),
(110, 1, 5, '2025-08-15'),
(111, 2, 4, '2025-09-25'),
(112, 4, 5, '2025-10-10'),
(113, 11, 4, '2025-10-25'),
(114, 13, 5, '2025-11-12'),
(115, 15, 4, '2025-11-28');

