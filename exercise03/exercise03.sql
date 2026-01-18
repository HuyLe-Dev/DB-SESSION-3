
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATETIME,
    total_amount DECIMAL(15, 2)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    


    PRIMARY KEY (order_id, product_id),
    

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);