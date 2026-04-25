
CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE Category (
    category_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE Product (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    category_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Product_Price_History (
    price_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    price REAL,
    start_date DATE,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    status TEXT CHECK(status IN ('placed','shipped','delivered')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Item (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    price_at_purchase REAL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    amount REAL,
    method TEXT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Coupon (
    coupon_id INTEGER PRIMARY KEY,
    code TEXT UNIQUE,
    discount REAL
);

CREATE TABLE Order_Coupon (
    order_id INTEGER,
    coupon_id INTEGER,
    PRIMARY KEY (order_id, coupon_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (coupon_id) REFERENCES Coupon(coupon_id)
);

INSERT INTO Customer VALUES
(1,'Aarav','aarav@sahyadri.edu.in'),
(2,'Diya','diya@sahyadri.edu.in'),
(3,'Rohan','rohan@sahyadri.edu.in'),
(4,'Sneha','sneha@sahyadri.edu.in'),
(5,'Kiran','kiran@sahyadri.edu.in'),
(6,'Meera','meera@sahyadri.edu.in'),
(7,'Aditya','aditya@sahyadri.edu.in'),
(8,'Pooja','pooja@sahyadri.edu.in'),
(9,'Rahul','rahul@sahyadri.edu.in'),
(10,'Nisha','nisha@sahyadri.edu.in');

INSERT INTO Category VALUES
(1,'Electronics'),
(2,'Clothing'),
(3,'Accessories');

INSERT INTO Product VALUES
(1,'Laptop',1),
(2,'Mobile Phone',1),
(3,'Headphones',1),
(4,'T-Shirt',2),
(5,'Jeans',2),
(6,'Jacket',2),
(7,'Watch',3),
(8,'Backpack',3),
(9,'Keyboard',1),
(10,'Mouse',1);

INSERT INTO Product_Price_History VALUES
(1,1,60000,'2024-01-01'),
(2,2,20000,'2024-01-01'),
(3,3,3000,'2024-01-01'),
(4,4,500,'2024-01-01'),
(5,5,1200,'2024-01-01'),
(6,6,2500,'2024-01-01'),
(7,7,1500,'2024-01-01'),
(8,8,800,'2024-01-01'),
(9,9,2000,'2024-01-01'),
(10,10,1000,'2024-01-01');

INSERT INTO Orders VALUES
(1,1,'placed',CURRENT_TIMESTAMP),
(2,2,'shipped',CURRENT_TIMESTAMP),
(3,3,'delivered',CURRENT_TIMESTAMP),
(4,4,'placed',CURRENT_TIMESTAMP),
(5,5,'shipped',CURRENT_TIMESTAMP),
(6,6,'delivered',CURRENT_TIMESTAMP),
(7,7,'placed',CURRENT_TIMESTAMP),
(8,8,'shipped',CURRENT_TIMESTAMP),
(9,9,'delivered',CURRENT_TIMESTAMP),
(10,10,'placed',CURRENT_TIMESTAMP);

INSERT INTO Order_Item VALUES
(1,1,1,60000),
(2,2,1,20000),
(3,3,2,3000),
(4,4,3,500),
(5,5,1,1200),
(6,6,2,2500),
(7,7,1,1500),
(8,8,1,800),
(9,9,2,2000),
(10,10,1,1000);

INSERT INTO Payment VALUES
(1,1,60000,'UPI'),
(2,2,20000,'Card'),
(3,3,6000,'Cash'),
(4,4,1500,'UPI'),
(5,5,1200,'Card'),
(6,6,5000,'UPI'),
(7,7,1500,'Cash'),
(8,8,800,'Card'),
(9,9,4000,'UPI'),
(10,10,1000,'Cash');

INSERT INTO Coupon VALUES
(1,'DISC10',10),
(2,'SAVE20',20);

INSERT INTO Order_Coupon VALUES
(1,1),(2,2),(3,1),(4,2),(5,1);

SELECT c.name, o.order_id, o.status
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id;

SELECT o.order_id, p.name, oi.quantity
FROM Orders o
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Product p ON oi.product_id = p.product_id;

SELECT order_id, SUM(quantity * price_at_purchase) AS total
FROM Order_Item
GROUP BY order_id;

SELECT order_id, method
FROM Payment;

SELECT p.name, c.name
FROM Product p
JOIN Category c ON p.category_id = c.category_id;