CREATE DATABASE SaleDB;
CREATE SCHEMA sales;
/*Tạo bảng Customers*/
CREATE TABLE sales.Customers(
    customer_id SERIAL PRIMARY KEY,
    first_name varchar(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    email varchar(30) NOT NULL UNIQUE,
    phone varchar(15)
);

/*Tạo bảng Products*/
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name varchar(100) NOT NULL,
    price NUMERIC(12,2) NOT NULL,
    stock_quantity int NOT NULL
);

/*Tạo bảng Orders ( Đơn hàng )*/
CREATE TABLE sales.Orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES sales.Customers(customer_id),
    order_date DATE NOT NULL
);

/*Bảng OrderItems ( Chi tiết đơn hàng, mỗi đơn hàng có nhiều sản phẩm*/
CREATE TABLE sales.OrderItems(
    order_item_id SERIAL PRIMARY KEY,
    order_id int  NOT NULL,
    product_id int NOT NULL,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES sales.Products(product_id),
    quantity INT NOT NULL CHECK ( quantity>=1 )
);



