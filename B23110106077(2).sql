-- Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

-- Cars Table
CREATE TABLE IF NOT EXISTS Cars (
    CarID INT PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Brand VARCHAR(50) NOT NULL,
    Year INT CHECK (Year >= 1900),
    Price DECIMAL(12,2) NOT NULL,
    Color VARCHAR(30),
    InventoryCount INT DEFAULT 0
);

-- Salespersons Table
CREATE TABLE IF NOT EXISTS Salespersons (
    SalespersonID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);

-- Sales Table
CREATE TABLE IF NOT EXISTS Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    CarID INT,
    SaleDate DATE,
    SalePrice DECIMAL(12,2),
    SalespersonID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID),
    FOREIGN KEY (SalespersonID) REFERENCES Salespersons(SalespersonID)
);

-- ServiceRecords Table
CREATE TABLE IF NOT EXISTS ServiceRecords (
    RecordID INT PRIMARY KEY,
    CarID INT,
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost DECIMAL(12,2),
    TechnicianID INT,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
);
-- Customers Table
INSERT INTO Customers (CustomerID, CustomerName, City, State, JoinDate) VALUES
(1, 'Ali Khan', 'Lahore', 'Punjab', '2022-01-15'),
(2, 'Sara Ahmed', 'Karachi', 'Sindh', '2021-05-10'),
(3, 'Usman Tariq', 'Islamabad', 'Islamabad', '2023-03-20'),
(4, 'Ayesha Malik', 'Multan', 'Punjab', '2020-07-18'),
(5, 'Hamza Iqbal', 'Faisalabad', 'Punjab', '2023-01-02'),
(6, 'Fatima Noor', 'Quetta', 'Balochistan', '2021-11-25'),
(7, 'Bilal Hussain', 'Karachi', 'Sindh', '2022-04-12'),
(8, 'Zara Shah', 'Rawalpindi', 'Punjab', '2023-05-22'),
(9, 'Omar Raza', 'Peshawar', 'KPK', '2022-09-30'),
(10, 'Hina Javed', 'Hyderabad', 'Sindh', '2020-12-01');

-- Cars Table
INSERT INTO Cars (CarID, Model, Brand, Year, Price, Color, InventoryCount) VALUES
(1, 'Civic', 'Honda', 2023, 4500000, 'White', 5),
(2, 'Corolla', 'Toyota', 2022, 3800000, 'Black', 3),
(3, 'Elantra', 'Hyundai', 2023, 4200000, 'Red', 4),
(4, 'City', 'Honda', 2021, 3200000, 'Silver', 2),
(5, 'Sportage', 'Kia', 2023, 6500000, 'Blue', 6),
(6, 'Sonata', 'Hyundai', 2022, 7200000, 'White', 1),
(7, 'Swift', 'Suzuki', 2023, 2800000, 'Grey', 7),
(8, 'Fortuner', 'Toyota', 2023, 13500000, 'Black', 2),
(9, 'Picanto', 'Kia', 2022, 2500000, 'Yellow', 3),
(10, 'Cultus', 'Suzuki', 2021, 2200000, 'Red', 5);

-- Salespersons Table
INSERT INTO Salespersons (SalespersonID, Name, Department, HireDate) VALUES
(1, 'Ahmed Raza', 'Sales', '2019-06-10'),
(2, 'Nida Farooq', 'Sales', '2020-03-15'),
(3, 'Imran Ali', 'Sales', '2021-07-05'),
(4, 'Sana Khalid', 'Sales', '2021-11-25'),
(5, 'Rashid Mehmood', 'Sales', '2020-09-12'),
(6, 'Waleed Khan', 'Sales', '2018-02-20'),
(7, 'Shazia Aslam', 'Sales', '2019-10-17'),
(8, 'Adnan Qureshi', 'Sales', '2022-01-01'),
(9, 'Mahnoor Jamil', 'Sales', '2023-05-12'),
(10, 'Furqan Sheikh', 'Sales', '2020-04-05');

-- Sales Table
INSERT INTO Sales (SaleID, CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, 1, '2023-02-10', 4500000, 1),
(2, 2, 5, '2023-03-15', 6500000, 3),
(3, 3, 3, '2023-04-20', 4200000, 2),
(4, 4, 2, '2023-05-05', 3800000, 4),
(5, 5, 8, '2023-06-12', 13500000, 5),
(6, 6, 4, '2023-07-01', 3200000, 6),
(7, 7, 7, '2023-08-10', 2800000, 7),
(8, 8, 6, '2023-09-18', 7200000, 8),
(9, 9, 9, '2023-10-02', 2500000, 9),
(10, 10, 10, '2023-11-15', 2200000, 10);

-- ServiceRecords Table
INSERT INTO ServiceRecords (RecordID, CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, 1, '2023-02-20', 'Oil Change', 5000, 101),
(2, 2, '2023-03-18', 'Brake Service', 12000, 102),
(3, 3, '2023-04-25', 'Engine Tuning', 20000, 103),
(4, 4, '2023-05-15', 'Tyre Replacement', 40000, 104),
(5, 5, '2023-06-20', 'Full Service', 60000, 105),
(6, 6, '2023-07-08', 'Oil Change', 5500, 101),
(7, 7, '2023-08-14', 'Battery Replacement', 15000, 106),
(8, 8, '2023-09-22', 'AC Repair', 25000, 107),
(9, 9, '2023-10-05', 'Full Service', 58000, 105),
(10, 10, '2023-11-20', 'Paint Job', 80000, 108);

--part 1
SELECT COUNT(*) AS total_customers
FROM Customers;
SELECT AVG(SalePrice) AS avg_sale_price
FROM Sales;
SELECT MAX(SalePrice) AS highest_sale_price
FROM Sales;
SELECT SUM(InventoryCount) AS total_inventory
FROM Cars;
SELECT MIN(SaleDate) AS earliest_sale, MAX(SaleDate) AS latest_sale
FROM Sales;

--part2
SELECT Brand, COUNT(DISTINCT Model) AS model_count
FROM Cars
GROUP BY Brand
ORDER BY model_count DESC;
SELECT s.SalespersonID, sp.Name,
       SUM(s.SalePrice) AS total_sales_amount,
       COUNT(*) AS sales_count
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name
ORDER BY total_sales_amount DESC;
SELECT c.Model, AVG(s.SalePrice) AS avg_sale_price, COUNT(*) AS times_sold
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
ORDER BY avg_sale_price DESC;
SELECT ServiceType, AVG(Cost) AS avg_service_cost, COUNT(*) AS service_count
FROM ServiceRecords
GROUP BY ServiceType
ORDER BY avg_service_cost DESC;
SELECT Brand, Color, COUNT(*) AS count_by_brand_color
FROM Cars
GROUP BY Brand, Color
ORDER BY Brand, count_by_brand_color DESC;


--part 3
SELECT Brand, COUNT(DISTINCT Model) AS model_count
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5
ORDER BY model_count DESC;
SELECT c.Model, COUNT(*) AS times_sold
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(*) > 10
ORDER BY times_sold DESC;
SELECT sp.SalespersonID, sp.Name, AVG(s.SalePrice) AS avg_sale_price
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY sp.SalespersonID, sp.Name
HAVING AVG(s.SalePrice) > 50000
ORDER BY avg_sale_price DESC;
-- PostgreSQL / standard SQL style:
SELECT EXTRACT(YEAR FROM SaleDate) AS year,
       EXTRACT(MONTH FROM SaleDate) AS month,
       COUNT(*) AS sales_count
FROM Sales
GROUP BY EXTRACT(YEAR FROM SaleDate), EXTRACT(MONTH FROM SaleDate)
HAVING COUNT(*) > 20
ORDER BY year, month;
SELECT ServiceType, AVG(Cost) AS avg_cost, COUNT(*) AS times_done
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500
ORDER BY avg_cost DESC;