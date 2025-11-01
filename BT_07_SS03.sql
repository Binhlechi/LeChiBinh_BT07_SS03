CREATE SCHEMA sales;
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0)
);
CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INTEGER NOT NULL,
    
    CONSTRAINT fk_orders_member 
    FOREIGN KEY (member_id) REFERENCES library.Members(member_id) 
    ON DELETE RESTRICT
);
CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity >= 1),
    
    CONSTRAINT fk_orderdetails_order
    FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id) 
    ON DELETE CASCADE,
    
    CONSTRAINT fk_orderdetails_product
    FOREIGN KEY (product_id) REFERENCES sales.Products(product_id) 
    ON DELETE RESTRICT,
    
    CONSTRAINT uq_order_product UNIQUE (order_id, product_id)
);
