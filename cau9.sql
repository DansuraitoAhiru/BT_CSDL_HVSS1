CREATE DATABASE store_management;
USE store_management;

CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(255)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE,
    StoreID INT,
    CustomerID INT,
    TotalAmount DECIMAL(18, 2),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE SalesDetails (
    SaleDetailID INT PRIMARY KEY,
    SaleID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(18, 2),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID)
);

INSERT INTO Stores (StoreID, StoreName) 
VALUES 
(1, 'Cửa hàng Hà Nội'),
(2, 'Winmart Mỹ Đình'),
(3, 'Circle K Hồ Tùng Mẫu'),
(5, 'Cửa hàng thả phanh Thái Béo');

INSERT INTO Customers (CustomerID, CustomerName) 
VALUES 
(101, 'Dansuraito Ahiru'),
(102, 'Dick Graysin'),
(103, 'Cay Gường');

INSERT INTO Sales (SaleID, SaleDate, StoreID, CustomerID, TotalAmount) 
VALUES 
(1, '2024-05-15', 1, 101, 12000.00), 
(2, '2024-06-20', 2, 101, 5000.00),
(3, '2024-07-11', 3, 102, 2500.00),
(4, '2025-03-10', 5, 102, 1500.00),
(5, '2025-08-25', 5, 103, 3500.00),
(6, '2026-04-12', 1, 101, 4500.00),
(7, '2026-05-02', 2, 102, 8000.00),
(8, '2026-05-14', 3, 103, 3000.00);

INSERT INTO SalesDetails (SaleDetailID, SaleID, ProductID, Quantity, UnitPrice) 
VALUES 
(1, 4, 10, 2, 500.00),
(2, 4, 20, 1, 500.00),
(3, 5, 10, 3, 500.00),
(4, 5, 30, 2, 1000.00);

-- yc 1
SELECT sto.StoreName, SUM(sa.TotalAmount) as storeAmount
FROM Stores sto
JOIN Sales sa on sa.StoreID = sto.StoreID
WHERE SaleDate BETWEEN '2026-04-01' AND '2026-06-30'
GROUP BY sto.StoreID
ORDER BY storeAmount DESC
LIMIT 3;

-- yc 2
SELECT sd.ProductID,
    SUM(sd.Quantity * sd.UnitPrice) AS revenue,
    ROUND(SUM(sd.Quantity * sd.UnitPrice) * 100.0 / (
        SELECT SUM(sd2.Quantity * sd2.UnitPrice)
        FROM Sales s2
        JOIN SalesDetails sd2
            ON s2.SaleID = sd2.SaleID
        WHERE s2.StoreID = 5 AND YEAR(s2.SaleDate) = YEAR(NOW()) - 1
    )) AS contributionPercent
FROM Sales s
JOIN SalesDetails sd ON s.SaleID = sd.SaleID
WHERE s.StoreID = 5 AND YEAR(s.SaleDate) = YEAR(NOW()) - 1
GROUP BY sd.ProductID;

-- yc 3
SELECT c.CustomerName,
    COUNT(sa.SaleID) AS totalOrders,
    SUM(sa.TotalAmount) AS totalSpending
FROM Customers c
JOIN Sales sa ON c.CustomerID = sa.CustomerID
WHERE YEAR(sa.SaleDate) = 2024
GROUP BY c.CustomerName
HAVING totalSpending > 10000
ORDER BY TotalSpending DESC;

-- yc 4
CREATE INDEX idx_sales_date ON Sales(SaleDate);
CREATE INDEX idx_sales_store ON Sales(StoreID);
CREATE INDEX idx_sales_customer ON Sales(CustomerID);
CREATE INDEX idx_sales_store_date ON Sales(StoreID, SaleDate);
CREATE INDEX idx_salesdetails_saleid ON SalesDetails(SaleID);
CREATE INDEX idx_salesdetails_product ON SalesDetails(ProductID);