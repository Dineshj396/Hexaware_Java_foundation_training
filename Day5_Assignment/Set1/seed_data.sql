USE retail_inventory;

INSERT INTO categories (category_name) VALUES
('Electronics'),
('Groceries'),
('Stationery'),
('Home Appliances'),
('Clothing'),
('Footwear'),
('Personal Care'),
('Sports'),
('Kitchen'),
('Toys');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('Apex Traders', '9876501001'),
('Metro Supplies', '9876501002'),
('Prime Goods', '9876501003'),
('Global Mart', '9876501004'),
('Sunrise Corp', '9876501005'),
('Value Distributors', '9876501006'),
('Royal Wholesale', '9876501007'),
('Bright Star Co', '9876501008'),
('Omega Logistics', '9876501009'),
('Green Leaf Inc', '9876501010');

INSERT INTO warehouses (warehouse_name, city) VALUES
('North Hub', 'Delhi'),
('South Hub', 'Chennai'),
('West Hub', 'Mumbai'),
('East Hub', 'Kolkata'),
('Central Hub', 'Nagpur'),
('Tech Hub', 'Bengaluru'),
('Deccan Hub', 'Hyderabad'),
('Coastal Hub', 'Kochi'),
('Pink City Hub', 'Jaipur'),
('Heritage Hub', 'Pune');

INSERT INTO products (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued) VALUES
('SKU-001', 'Wireless Mouse', 1, 1, 15, 'NO'),
('SKU-002', 'Basmati Rice 5kg', 2, 2, 20, 'NO'),
('SKU-003', 'A4 Notebook Pack', 3, 3, 25, 'NO'),
('SKU-004', 'Electric Kettle', 4, 4, 10, 'NO'),
('SKU-005', 'Cotton T-Shirt', 5, 5, 30, 'NO'),
('SKU-006', 'Running Shoes', 6, 6, 12, 'NO'),
('SKU-007', 'Herbal Shampoo', 7, 7, 18, 'NO'),
('SKU-008', 'Cricket Bat', 8, 8, 8, 'NO'),
('SKU-009', 'Steel Flask', 9, 9, 15, 'NO'),
('SKU-010', 'Building Blocks', 10, 10, 10, 'NO'),
('SKU-011', 'Wired Earphones', 1, 1, 10, 'YES'),
('SKU-012', 'Old Wall Clock', 4, 4, 5, 'YES');

INSERT INTO inventory (sku, warehouse_id, quantity) VALUES
('SKU-001', 1, 40),
('SKU-002', 2, 65),
('SKU-003', 3, 120),
('SKU-004', 4, 25),
('SKU-005', 5, 80),
('SKU-006', 6, 30),
('SKU-007', 7, 50),
('SKU-008', 8, 15),
('SKU-009', 9, 45),
('SKU-010', 10, 22),
('SKU-011', 1, 5),
('SKU-012', 4, 3);

SELECT 'categories' AS table_name, COUNT(*) AS row_count FROM categories
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| categories |        10 |
| suppliers  |        10 |
| warehouses |        10 |
| products   |        12 |
| inventory  |        12 |
+------------+-----------+

this file inserts sample rows into all five retail inventory tables.
each table gets at least ten rows including two discontinued products for testing.
the final query prints the total row count for every table to confirm loading.
*/
