DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id  INT PRIMARY KEY,
    name         VARCHAR(100),
    email        VARCHAR(150),
    city         VARCHAR(80),
    signup_date  DATE
);

CREATE TABLE products (
    product_id  INT PRIMARY KEY,
    name        VARCHAR(200),
    category    VARCHAR(80),
    price       DECIMAL(10,2),
    stock_qty   INT
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT REFERENCES customers(customer_id),
    order_date   DATE,
    status       VARCHAR(30),
    total_amount DECIMAL(12,2)
);

CREATE TABLE order_items (
    item_id    INT PRIMARY KEY,
    order_id   INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity   INT
);

INSERT INTO customers VALUES
(1, 'Aarav Shah',  'aarav@mail.com',  'Mumbai',    '2023-01-10'),
(2, 'Priya Nair',  'priya@mail.com',  'Delhi',     '2023-03-22'),
(3, 'Rohan Mehta', 'rohan@mail.com',  'Pune',      '2023-06-05'),
(4, 'Sara Thomas', 'sara@mail.com',   'Chennai',   '2024-01-15'),
(5, 'Karan Joshi', 'karan@mail.com',  'Bangalore', '2024-02-20');

INSERT INTO products VALUES
(1, 'Laptop Pro',     'Electronics', 75000, 50),
(2, 'Wireless Mouse', 'Electronics',  1200, 200),
(3, 'Running Shoes',  'Footwear',     4500, 150),
(4, 'Python Book',    'Books',         899, 300),
(5, 'Cotton T-Shirt', 'Clothing',      599, 500);

INSERT INTO orders VALUES
(1, 1, '2023-02-01', 'Delivered', 75000),
(2, 2, '2023-04-10', 'Delivered',  1200),
(3, 3, '2023-07-15', 'Shipped',    4500),
(4, 1, '2024-01-20', 'Delivered',   899),
(5, 4, '2024-02-25', 'Pending',     599);

INSERT INTO order_items VALUES
(1, 1, 1, 1),
(2, 2, 2, 1),
(3, 3, 3, 1),
(4, 4, 4, 1),
(5, 5, 5, 1);