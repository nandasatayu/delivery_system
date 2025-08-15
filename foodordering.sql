-- Create database
CREATE DATABASE FoodOrderingDB;
USE FoodOrderingDB;

-- Table: Restaurant
CREATE TABLE Restaurant (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    phone VARCHAR(15)
);

-- Table: Menu
CREATE TABLE Menu (
    menu_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(6,2) NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(restaurant_id)
);

-- Table: Customer
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Table: Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    restaurant_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(8,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(restaurant_id)
);

-- Table: Order_Items
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    menu_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (menu_id) REFERENCES Menu(menu_id)
);

-- Restaurants
INSERT INTO Restaurant (name, location, phone) VALUES
('Pizza Palace', 'Kolkata', '9876543210'),
('Burger Hub', 'Delhi', '8765432109');

-- Menu Items
INSERT INTO Menu (restaurant_id, item_name, price) VALUES
(1, 'Margherita Pizza', 299.00),
(1, 'Pepperoni Pizza', 399.00),
(2, 'Cheese Burger', 199.00),
(2, 'Veggie Burger', 179.00);

-- Customers
INSERT INTO Customer (name, email, phone) VALUES
('Rahul Sharma', 'rahul@example.com', '9123456780'),
('Priya Mehta', 'priya@example.com', '9876501234');

DELIMITER //
CREATE PROCEDURE PlaceOrder(
    IN p_customer_id INT,
    IN p_restaurant_id INT,
    IN p_menu_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE item_price DECIMAL(6,2);
    DECLARE total_price DECIMAL(8,2);

    SELECT price INTO item_price FROM Menu WHERE menu_id = p_menu_id;
    SET total_price = item_price * p_quantity;

    INSERT INTO Orders (customer_id, restaurant_id, total_amount)
    VALUES (p_customer_id, p_restaurant_id, total_price);

    INSERT INTO Order_Items (order_id, menu_id, quantity)
    VALUES (LAST_INSERT_ID(), p_menu_id, p_quantity);
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE PlaceOrder(
    IN p_customer_id INT,
    IN p_restaurant_id INT,
    IN p_menu_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE item_price DECIMAL(6,2);
    DECLARE total_price DECIMAL(8,2);

    SELECT price INTO item_price FROM Menu WHERE menu_id = p_menu_id;
    SET total_price = item_price * p_quantity;

    INSERT INTO Orders (customer_id, restaurant_id, total_amount)
    VALUES (p_customer_id, p_restaurant_id, total_price);

    INSERT INTO Order_Items (order_id, menu_id, quantity)
    VALUES (LAST_INSERT_ID(), p_menu_id, p_quantity);
END //
DELIMITER ;
DELIMITER //
CREATE PROCEDURE PlaceOrder(
    IN p_customer_id INT,
    IN p_restaurant_id INT,
    IN p_menu_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE item_price DECIMAL(6,2);
    DECLARE total_price DECIMAL(8,2);

    SELECT price INTO item_price FROM Menu WHERE menu_id = p_menu_id;
    SET total_price = item_price * p_quantity;

    INSERT INTO Orders (customer_id, restaurant_id, total_amount)
    VALUES (p_customer_id, p_restaurant_id, total_price);

    INSERT INTO Order_Items (order_id, menu_id, quantity)
    VALUES (LAST_INSERT_ID(), p_menu_id, p_quantity);
END //
DELIMITER ;

CREATE VIEW TopSellingItems AS
SELECT m.item_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Menu m ON oi.menu_id = m.menu_id
GROUP BY m.item_name
ORDER BY total_sold DESC;


SELECT restaurant_id, DATE(order_date) AS order_day, SUM(total_amount) AS total_sales
FROM Orders
GROUP BY restaurant_id, DATE(order_date);


SELECT * FROM Orders
WHERE restaurant_id = 1 AND DATE(order_date) = CURDATE();


SELECT * FROM TopSellingItems;


