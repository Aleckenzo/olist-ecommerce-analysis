-- Criação do banco
CREATE DATABASE ecommerce_olist;
USE ecommerce_olist;

-- Tabelas
CREATE TABLE clientes (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state CHAR(2)
);

CREATE TABLE pedidos (
  order_id VARCHAR(50) PRIMARY KEY,
  customer_id VARCHAR(50),
  order_status VARCHAR(20),
  order_purchase_timestamp DATETIME NULL,
  order_approved_at DATETIME NULL,
  order_delivered_carrier_date DATETIME NULL,
  order_delivered_customer_date DATETIME NULL,
  order_estimated_delivery_date DATETIME NULL,
  CONSTRAINT fk_pedidos_clientes
    FOREIGN KEY (customer_id) REFERENCES clientes(customer_id)
);

CREATE TABLE produtos (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE TABLE itens_pedido (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME NULL,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_itens_pedido_pedidos
        FOREIGN KEY (order_id) REFERENCES pedidos(order_id),
    CONSTRAINT fk_itens_pedido_produtos
        FOREIGN KEY (product_id) REFERENCES produtos(product_id)
);