create database eco_db;
use eco_db;

CREATE TABLE Customers(
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city varchar(90)
);


CREATE TABLE Categories(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2),
    stock INT DEFAULT 10
);



CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(10, 2)
    );


CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO customers VALUES ('Anu', 'anu@example.com', '9876543345', 'Dharwad, India');
INSERT INTO customers VALUES ('Bharath batt', 'bharath@example.com', '9345543345', 'Bengaluru, India');
INSERT INTO customers VALUES ('sham', NULL, '9998887776', 'Mumbai, India');
INSERT INTO products VALUES (143,'smart phone', 'Vidioes,social media', 2129.99,25);
INSERT INTO products VALUES (123,'Wireless Mouse', 'Ergonomic design', 3799.99,10);
INSERT INTO products VALUES (120,'keypad', 'design', 799.99, 13);
INSERT INTO products VALUES (121,'charger', 'elcronic', 1799.99, 22);
SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET price = 2799.99
WHERE name = 'smart phone';

UPDATE customers
SET email = 'sham@example.com', phone = '8888888888'
WHERE name = 'sham';


DELETE FROM customers
WHERE name = 'Anu';

DELETE FROM products
WHERE product_id = 120;

select * from products;
select * from customers;


SELECT name, price FROM products;

SELECT * FROM products
WHERE price > 1000 AND stock > 15;

SELECT * FROM products
WHERE name = 'Smartwatch' OR price < 500;


SELECT * FROM customers
WHERE name LIKE 'A%';


SELECT * FROM products
WHERE price BETWEEN 900 AND 3000;


SELECT * FROM products
ORDER BY price ASC;


SELECT * FROM products
ORDER BY price DESC;


SELECT * FROM products
ORDER BY price DESC
LIMIT 3;








