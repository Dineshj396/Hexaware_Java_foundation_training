DROP DATABASE IF EXISTS logistics_analysis;
CREATE DATABASE logistics_analysis;
USE logistics_analysis;

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY AUTO_INCREMENT,
    hub_name VARCHAR(60) NOT NULL UNIQUE,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY AUTO_INCREMENT,
    carrier_name VARCHAR(60) NOT NULL UNIQUE,
    mode VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(80) NOT NULL,
    role_title VARCHAR(50) NOT NULL,
    supervisor_id INT NULL,
    FOREIGN KEY (supervisor_id) REFERENCES employees(emp_id)
) ENGINE=InnoDB;

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    origin_hub_id INT NOT NULL,
    dest_hub_id INT NOT NULL,
    carrier_id INT NOT NULL,
    customer_id INT NOT NULL,
    ship_date DATE NOT NULL,
    promised_date DATE NOT NULL,
    delivered_date DATE NOT NULL,
    shipping_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (dest_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT NOT NULL,
    event_date DATE NOT NULL,
    event_type VARCHAR(30) NOT NULL,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
) ENGINE=InnoDB;

INSERT INTO hubs (hub_name, city) VALUES
('West Hub', 'Mumbai'),
('North Hub', 'Delhi'),
('South Hub', 'Chennai'),
('East Hub', 'Kolkata');

INSERT INTO carriers (carrier_name, mode) VALUES
('SwiftAir', 'AIR'),
('RoadKing', 'ROAD'),
('BlueLine', 'ROAD'),
('SafeCargo', 'RAIL');

INSERT INTO customers (customer_name, city) VALUES
('Apex Corp', 'Mumbai'),
('Zen Retail', 'Delhi'),
('Metro Foods', 'Chennai'),
('Orbit Tech', 'Bengaluru'),
('Sky Traders', 'Pune');

INSERT INTO employees (emp_name, role_title, supervisor_id) VALUES
('Rajesh Nair', 'Operations Head', NULL),
('Priya Menon', 'Hub Manager', 1),
('Arjun Rao', 'Hub Manager', 1),
('Sneha Iyer', 'Dispatch Lead', 2),
('Karan Verma', 'Dispatch Lead', 3);

INSERT INTO shipments (origin_hub_id, dest_hub_id, carrier_id, customer_id, ship_date, promised_date, delivered_date, shipping_cost) VALUES
(1, 1, 1, 1, '2026-11-01', '2026-11-03', '2026-11-04', 1200.00),
(1, 2, 2, 1, '2026-11-02', '2026-11-05', '2026-11-09', 1800.00),
(1, 3, 2, 1, '2026-11-03', '2026-11-06', '2026-11-10', 1500.00),
(1, 4, 3, 1, '2026-11-04', '2026-11-07', '2026-11-07', 950.00),
(2, 1, 1, 2, '2026-11-05', '2026-11-07', '2026-11-07', 2100.00),
(2, 3, 2, 3, '2026-11-06', '2026-11-09', '2026-11-12', 1650.00),
(2, 4, 3, 4, '2026-11-07', '2026-11-10', '2026-11-11', 1100.00),
(3, 1, 1, 3, '2026-11-08', '2026-11-10', '2026-11-11', 1900.00),
(3, 2, 3, 4, '2026-11-09', '2026-11-12', '2026-11-12', 1400.00),
(3, 4, 2, 5, '2026-11-10', '2026-11-13', '2026-11-17', 1750.00);

INSERT INTO delivery_events (shipment_id, event_date, event_type) VALUES
(1, '2026-11-04', 'DELIVERED'),
(2, '2026-11-07', 'DELAYED'),
(2, '2026-11-09', 'DELIVERED'),
(3, '2026-11-08', 'DELAYED'),
(4, '2026-11-07', 'DELIVERED'),
(6, '2026-11-11', 'DAMAGED'),
(8, '2026-11-11', 'DELIVERED'),
(10, '2026-11-15', 'DELAYED');

SELECT 'hubs' AS table_name, COUNT(*) AS row_count FROM hubs
UNION ALL
SELECT 'carriers', COUNT(*) FROM carriers
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL
SELECT 'delivery_events', COUNT(*) FROM delivery_events;

/*
output
+-----------------+-----------+
| table_name      | row_count |
+-----------------+-----------+
| hubs            |         4 |
| carriers        |         4 |
| customers       |         5 |
| employees       |         5 |
| shipments       |        10 |
| delivery_events |         8 |
+-----------------+-----------+

this file creates the logistics analysis database with hubs, carriers, customers, employees, shipments, and events.
it includes a hub with no outbound shipments, an unused carrier, and employees linked to supervisors.
the final query prints row counts for all six tables to confirm the sample data loaded cleanly.
*/
