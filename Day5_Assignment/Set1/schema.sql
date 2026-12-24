DROP DATABASE IF EXISTS retail_inventory;
CREATE DATABASE retail_inventory;
USE retail_inventory;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL UNIQUE,
    supplier_phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    sku VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    is_discontinued VARCHAR(3) NOT NULL DEFAULT 'NO',
    CONSTRAINT chk_reorder_non_neg CHECK (reorder_level >= 0),
    CONSTRAINT chk_discontinued CHECK (is_discontinued IN ('YES', 'NO')),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers (supplier_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    sku VARCHAR(20) NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    CONSTRAINT uq_sku_warehouse UNIQUE (sku, warehouse_id),
    CONSTRAINT chk_quantity_non_neg CHECK (quantity >= 0),
    CONSTRAINT fk_inventory_product FOREIGN KEY (sku)
        REFERENCES products (sku)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

SHOW TABLES;

/*
output
+----------------------------+
| Tables_in_retail_inventory |
+----------------------------+
| categories                 |
| inventory                  |
| products                   |
| suppliers                  |
| warehouses                 |
+----------------------------+

this file creates the retail inventory database with five normalized innodb tables.
it adds primary keys, foreign keys, unique rules, default values, and check rules.
it uses on delete restrict and on update cascade to protect related stock records.
*/
