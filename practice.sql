-- -- 1. Categories
-- CREATE TABLE Categories (
--     CategoryID   INT PRIMARY KEY,
--     CategoryName VARCHAR(50) UNIQUE NOT NULL
-- );

-- -- 2. Products
-- CREATE TABLE Products (
--     ProductID   INT PRIMARY KEY,
--     ProductName VARCHAR(100) NOT NULL,
--     CategoryID  INT,
--     Price       DECIMAL(10,2) CHECK (Price > 0),
--     FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
-- );

-- -- 3. Customers
-- CREATE TABLE Customers (
--     CustomerID   INT PRIMARY KEY,
--     CustomerName VARCHAR(100) NOT NULL,
--     Email        VARCHAR(100) UNIQUE,
--     City         VARCHAR(50) DEFAULT 'Ludhiana',
--     Age          INT CHECK (Age >= 18),
--     JoinDate     DATE NOT NULL
-- );

-- -- 4. Orders
-- CREATE TABLE Orders (
--     OrderID    INT PRIMARY KEY,
--     CustomerID INT,
--     ProductID  INT,
--     Quantity   INT CHECK (Quantity > 0),
--     OrderDate  DATE NOT NULL,
--     FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
--     FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
-- );
-- 1. Categories
-- INSERT INTO Categories (CategoryID, CategoryName) VALUES
-- (1, 'Electronics'),
-- (2, 'Groceries'),
-- (3, 'Clothing'),
-- (4, 'Furniture'),
-- (5, 'Books');

-- -- 2. Products
-- INSERT INTO Products (ProductID, ProductName, CategoryID, Price) VALUES
-- (101, 'Wireless Mouse', 1, 799.00),
-- (102, 'Basmati Rice 5kg', 2, 650.50),
-- (103, 'Cotton T-Shirt', 3, 499.00),
-- (104, 'Office Chair', 4, 4999.99),
-- (105, 'SQL Guide Book', 5, 350.00);

-- -- 3. Customers
-- INSERT INTO Customers (CustomerID, CustomerName, Email, City, Age, JoinDate) VALUES
-- (201, 'Amit Sharma', 'amit.sharma@email.com', 'Ludhiana', 28, '2023-01-15'),
-- (202, 'Priya Verma', 'priya.verma@email.com', 'Delhi', 34, '2022-11-02'),
-- (203, 'Rohan Gupta', 'rohan.gupta@email.com', 'Mumbai', 22, '2024-03-10'),
-- (204, 'Sneha Kaur', 'sneha.kaur@email.com', 'Chandigarh', 19, '2023-07-25'),
-- (205, 'Vikram Singh', DEFAULT, 'Ludhiana', 45, '2021-09-05');

-- -- 4. Orders
-- INSERT INTO Orders (OrderID, CustomerID, ProductID, Quantity, OrderDate) VALUES
-- (301, 201, 101, 2, '2024-01-10'),
-- (302, 202, 103, 1, '2024-02-14'),
-- (303, 203, 104, 1, '2024-03-05'),
-- (304, 204, 102, 3, '2024-04-20'),
-- (305, 205, 105, 5, '2024-05-01');
-- select * from Categories;
-- select * from Products;     
-- select * from Customers;
-- select * from Orders;
-- select * FROM categories;
-- select * from customers; 
-- select distinct city from customers;
-- select productname from products where price >500;
-- select customername , age from customers
-- where age between 25 and 30 ;
-- select customername , city FROM  customers 
-- where city = 'Delhi'or city = 'Mumbai';
-- select productname, price from  products
-- order by price desc 
-- limit 3;
-- select productname, price from  products
-- order by price desc 
-- limit 1;
-- select city , count(*) as customer_count from customers
-- group by city ;
-- select city , count(*) as customer_count from customers
-- group by city
-- having count (*)>1; ;
-- select productname,price ,
-- case WHEN price>1000 then 'Premium Product'
-- when price between 500 and 1000 then 'Standard'
-- else 'BUdgetProduct'
-- end as product_category 
-- from products;

-- select productname,price ,
-- case WHEN price>1000 then 10
-- when price between 500 and 1000 then 5
-- else 2
-- end as Discount_Price
-- from products;
-- select c.customername , p.productname, q.quantity
-- from orders q
-- join customers c on c.customerid= q.customerid
-- join products p on p.productid = q.productid;
-- select c.customername , c.customerid 
-- FROM customers c
-- left join orders o on c.customerid = o.customerid
-- where o.orderid is Null ;
-- select productname, price,
-- price>(select avg(price) from products) 
-- from products;
-- select productname from products
-- order by price desc 
-- limit 1 offset 1;
-- select productname from products
-- order by price desc 
-- limit 1 offset 2;
-- select c.categoryname , count(*) as product_count
-- from products p 
-- join categories c on c.categoryid = p.catergoryid
-- group by c.categoryname;

-- select * from categories ;
-- select * from products;
-- select * from customers;
-- ========== CREATE TABLES ==========

-- CREATE TABLE Customerss (
--     customer_id INT PRIMARY KEY,
--     name VARCHAR(50),
--     city VARCHAR(50),
--     signup_date DATE
-- );

-- CREATE TABLE Productss (
--     product_id INT PRIMARY KEY,
--     product_name VARCHAR(50),
--     category VARCHAR(50),
--     cost_price DECIMAL(10,2)
-- );

-- CREATE TABLE Orderss (
--     order_id INT PRIMARY KEY,
--     customer_id INT,
--     order_date DATE,
--     status VARCHAR(20),
--     FOREIGN KEY (customer_id) REFERENCES Customerss(customer_id)
-- );

-- CREATE TABLE OrderItem (
--     item_id INT PRIMARY KEY,
--     order_id INT,
--     product_id INT,
--     quantity INT,
--     price DECIMAL(10,2),
--     FOREIGN KEY (order_id) REFERENCES Orderss(order_id),
--     FOREIGN KEY (product_id) REFERENCES Productss(product_id)
-- );

-- CREATE TABLE Employee (
--     employee_id INT PRIMARY KEY,
--     name VARCHAR(50),
--     manager_id INT,
--     department VARCHAR(50),
--     salary DECIMAL(10,2)
-- );


-- ========== INSERT DATA ==========

-- INSERT INTO Customerss (customer_id, name, city, signup_date) VALUES
-- (1, 'Aman', 'Delhi', '2023-11-15'),
-- (2, 'Riya', 'Mumbai', '2024-02-10'),
-- (3, 'Karan', 'Delhi', '2024-01-05'),
-- (4, 'Sneha', 'Pune', '2023-06-20'),
-- (5, 'Vikram', 'Delhi', '2024-03-01'),
-- (6, 'Priya', 'Bangalore', '2023-09-12'),
-- (7, 'Arjun', 'Mumbai', '2024-04-18');

-- INSERT INTO Productss(product_id, product_name, category, cost_price) VALUES
-- (101, 'Laptop', 'Electronics', 40000),
-- (102, 'Mouse', 'Electronics', 300),
-- (103, 'T-Shirt', 'Apparel', 200),
-- (104, 'Jeans', 'Apparel', 800),
-- (105, 'Headphones', 'Electronics', 1500),
-- (106, 'Backpack', 'Accessories', 900),
-- (107, 'Watch', 'Accessories', 2500),
-- (108, 'Shoes', 'Apparel', 1800);

-- INSERT INTO Orderss (order_id, customer_id, order_date, status) VALUES
-- (1001, 1, '2024-01-10', 'Delivered'),
-- (1002, 1, '2024-03-15', 'Delivered'),
-- (1003, 2, '2024-02-20', 'Cancelled'),
-- (1004, 3, '2024-04-05', 'Delivered'),
-- (1005, 3, '2024-05-10', 'Pending'),
-- (1006, 4, '2023-08-01', 'Delivered'),
-- (1007, 4, '2024-01-25', 'Delivered'),
-- (1008, 5, '2024-06-01', 'Delivered'),
-- (1009, 1, '2024-06-15', 'Delivered'),
-- (1010, 6, '2023-10-05', 'Delivered'),
-- (1011, 3, '2024-06-20', 'Delivered'),
-- (1012, 2, '2024-06-25', 'Delivered');

-- INSERT INTO OrderItem (item_id, order_id, product_id, quantity, price) VALUES
-- (1, 1001, 101, 1, 45000),
-- (2, 1001, 102, 2, 400),
-- (3, 1002, 105, 1, 2000),
-- (4, 1003, 103, 3, 500),
-- (5, 1004, 104, 2, 1200),
-- (6, 1005, 108, 1, 2500),
-- (7, 1006, 106, 1, 1200),
-- (8, 1007, 101, 1, 44000),
-- (9, 1008, 107, 2, 3000),
-- (10, 1009, 103, 5, 500),
-- (11, 1010, 105, 1, 2000),
-- (12, 1011, 102, 3, 400),
-- (13, 1012, 108, 1, 2500);

-- INSERT INTO Employee (employee_id, name, manager_id, department, salary) VALUES
-- (1, 'Rahul', NULL, 'Management', 150000),
-- (2, 'Neha', 1, 'Sales', 90000),
-- (3, 'Suresh', 1, 'Sales', 85000),
-- (4, 'Anita', 2, 'Sales', 60000),
-- (5, 'Deepak', 2, 'Sales', 58000),
-- (6, 'Meera', 3, 'Support', 55000);
-- select * from customerss;
-- select * from productss;
-- select * from orderitem;
-- select * from orderss;
-- select * from employee;
-- select * from customerss 
-- where city = 'Delhi' and signup_date >'2024-01-01';

select c.name, o.status, o.order_id
from orderss o 
 join customerss c on c.customer_id = o.customer_id
 WHERE o.order_date >= CURRENT_DATE-INTERVAL '6 MONTH';

