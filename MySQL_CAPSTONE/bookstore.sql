-- CREATING DATABASE
CREATE DATABASE bookstore;

-- VIEWING AVAILABLE DATABASE
SHOW DATABASES;


-- USING DB TO STORE THE DATA
USE bookstore;


-- CREATING TABLES IN DATABASE
-- ADMIN TABLE:
CREATE TABLE Admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('Manager', 'Staff') DEFAULT 'Staff'
);

-- BOOKS TABLE:
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category VARCHAR(100),
    published_date DATE
);

-- CUSTOMERS TABLE:
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ORDERS TABLE:
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('Pending', 'Completed', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE CASCADE
);

-- ORDER_ITEMS TABLE:
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    book_id INT,
    quantity INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE
);





-- DELETING ALL THE TABLES
DROP TABLE admins;
DROP TABLE books;
DROP TABLE customers;
DROP TABLE order_items;
DROP TABLE orders;





-- DISPLAYING TABLES CREATED IN DATABASE
SHOW TABLES;





-- INSERTING ROWS IN THE TABLES
-- BOOKS TABLE:
INSERT INTO Books (title, author, price, stock, category, published_date) VALUES
('The Alchemist', 'Paulo Coelho', 14.50, 45, 'Fiction', '1988-01-01'),
('Atomic Habits', 'James Clear', 18.00, 35, 'Self-Help', '2018-10-16'),
('The Hobbit', 'J.R.R. Tolkien', 12.75, 60, 'Fantasy', '1937-09-21'),
('Sapiens', 'Yuval Noah Harari', 22.00, 25, 'History', '2011-01-01'),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 16.25, 40, 'Finance', '1997-04-01');

-- CUSTOMERS TABLE:
INSERT INTO Customers (name, email, phone, address) VALUES
('Rahul Sharma', 'rahul.sharma@example.com', '9876543210', '45 MG Road, Chennai'),
('Priya Patel', 'priya.patel@example.com', '8765432109', '78 Park Street, Mumbai'),
('Arjun Kumar', 'arjun.kumar@example.com', '7654321098', '23 Anna Nagar, Chennai'),
('Sneha Reddy', 'sneha.reddy@example.com', '6543210987', '56 Jubilee Hills, Hyderabad'),
('Vikram Singh', 'vikram.singh@example.com', '9432108765', '89 Brigade Road, Bangalore');

-- ORDERS TABLE:
INSERT INTO Orders (customer_id, total_amount, status) VALUES
(1, 47.00, 'Completed'),
(2, 12.75, 'Pending'),
(3, 44.00, 'Completed'),
(4, 16.25, 'Cancelled'),
(5, 29.00, 'Pending');

-- ORDER_ITEMS TABLE:
INSERT INTO Order_Items (order_id, book_id, quantity, subtotal) VALUES
(1, 1, 2, 29.00),
(1, 2, 1, 18.00),
(2, 3, 1, 12.75),
(3, 4, 2, 44.00),
(4, 5, 1, 16.25),
(5, 1, 2, 29.00);

-- ADMIN TABLE:
INSERT INTO Admins (username, password_hash, role) VALUES
('admin1', 'hashedpassword1', 'Manager'),
('staff1', 'hashedpassword2', 'Staff'),
('admin2', 'hashedpassword3', 'Manager'),
('staff2', 'hashedpassword4', 'Staff'),
('staff3', 'hashedpassword5', 'Staff');





-- SELECTING ALL THE RECORDS OF THE TABLE
SELECT*FROM admins;
SELECT*FROM books;
SELECT*FROM customers;
SELECT*FROM order_items;
SELECT*FROM orders;





-- SELECTING CUSTOMERS ORDER WITH DETAILS
SELECT c.name, o.order_id, o.order_date, SUM(oi.subtotal) AS total_price
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id;

-- SELECTING BEST SELLING BOOKS BY CATEGORY
SELECT b.category, b.title, SUM(oi.quantity) AS total_sold
FROM Books b
JOIN Order_Items oi ON b.book_id = oi.book_id
GROUP BY b.category, b.book_id
ORDER BY total_sold DESC;

-- SELECTING CUSTOMERS WITH ORDER AMOUNT AND THE ORDER STATUS
SELECT DISTINCT c.name, o.total_amount, o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- SELECTING QUANTITY OF BOOKS AND ITS SUBTOTAL
SELECT DISTINCT b.title, oi.quantity, oi.subtotal
FROM Books b
INNER JOIN Order_Items oi
ON b.book_id = oi.book_id;

-- SELECTING CUSTOMERS AND THEIR ORDER DETAILS
SELECT c.name,o.status
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;




-- DELETING PROCEDURE
DROP PROCEDURE IF EXISTS ProcessOrder;

-- CREATING PROCEDURE FOR ORDER PROCESSING
DELIMITER //
CREATE PROCEDURE ProcessOrder(IN cust_id INT, IN p_book_id INT, IN qty INT)
BEGIN
    DECLARE book_price DECIMAL(10,2);
    DECLARE total DECIMAL(10,2);
    SELECT price INTO book_price FROM Books WHERE book_id = p_book_id;
    SET total = book_price * qty;
    INSERT INTO Orders (customer_id, order_date, total_amount, status)
    VALUES (cust_id, NOW(), total, 'Pending');
END 
DELIMITER ;


-- CREATING PROCEDURE TO ROLLBACK THE FAILURE
DELIMITER //
CREATE PROCEDURE UpdateStockSafe()
BEGIN
    START TRANSACTION;
    UPDATE Books
    SET stock = stock - 5
    WHERE book_id = 1
    AND stock >= 5;
    IF ROW_COUNT() = 0 THEN
        ROLLBACK;
    ELSE
        COMMIT;
    END IF;
END
DELIMITER ;


-- CALLING THE PROCEDURE:
CALL ProcessOrder(1, 2, 3);

CALL UpdateStockSafe();



-- CREATING NEW TRIGGER FOR STOCK MANAGEMENT:
CREATE TRIGGER UpdateStock AFTER INSERT ON Order_Items
FOR EACH ROW
UPDATE Books SET stock = stock - NEW.quantity WHERE book_id = NEW.book_id;



-- ENSURING THE ORDER CONSISTENCY WITHIN TRANSACTIONS:
START TRANSACTION;
INSERT INTO Orders (customer_id, order_date, total_amount, status)
VALUES (1, NOW(), 150.00, 'Pending');
INSERT INTO Order_Items (order_id, book_id, quantity, subtotal)
VALUES (LAST_INSERT_ID(), 2, 3, 150.00);
COMMIT;


-- 
START TRANSACTION;
UPDATE Books
SET stock = stock - 5
WHERE book_id = 1
AND stock >= 5;
SELECT ROW_COUNT() AS updated_rows;
COMMIT;


-- CREATING AN INDEX TO OPTIMIZE QUERY
CREATE INDEX idx_cus_email ON Customers(email);

-- ANALYZING THE QUERIES
EXPLAIN SELECT * FROM Orders WHERE customer_id = 5;

-- CREATING VIEW FOR ORDER SUMMARY
CREATE VIEW OrderSummary AS
SELECT o.order_id, c.name, o.order_date, o.total_amount, o.status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

-- CREATING USER DEFINED FUNCTION TO CALCULATE 20% DISCOUNT
CREATE FUNCTION CalculateDiscount(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL
RETURN amount * 0.20;

SELECT CalculateDiscount(1500.00) AS discount;

-- DROPPING VIEW
DROP VIEW ordersummary;



-- SECURITY AND ACCESS CONTROL


CREATE USER 'madhumitha'@'localhost' IDENTIFIED BY 'madhu26';
GRANT ALL PRIVILEGES ON Bookstore .* TO 'madhumitha'@'localhost';

CREATE USER 'ammu'@'localhost' IDENTIFIED BY 'ammu123';
GRANT SELECT ON Bookstore .* TO 'ammu'@'localhost';


SELECT User, Host FROM mysql.user;
SHOW GRANTS FOR 'madhumitha'@'localhost';

SHOW GRANTS;

REVOKE SELECT ON books FROM 'madhumitha'@'localhost';
