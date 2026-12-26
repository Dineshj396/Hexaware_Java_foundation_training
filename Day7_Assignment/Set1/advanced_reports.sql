USE logistics_analysis;

SELECT s.shipment_id,
       c.carrier_name,
       cu.customer_name,
       DATEDIFF(s.delivered_date, s.promised_date) AS delay_days
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
INNER JOIN customers cu ON s.customer_id = cu.customer_id
WHERE DATEDIFF(s.delivered_date, s.promised_date) > 2
ORDER BY delay_days DESC;

SELECT h.hub_id,
       h.hub_name,
       h.city
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;

SELECT c.carrier_name,
       COUNT(s.shipment_id) AS shipment_count
FROM shipments s
RIGHT JOIN carriers c ON s.carrier_id = c.carrier_id
GROUP BY c.carrier_id, c.carrier_name
ORDER BY shipment_count DESC, c.carrier_name;

SELECT e.emp_name AS employee,
       e.role_title,
       COALESCE(m.emp_name, 'TOP LEVEL') AS supervisor
FROM employees e
LEFT JOIN employees m ON e.supervisor_id = m.emp_id
ORDER BY e.emp_id;

SELECT s.shipment_id,
       h1.hub_name AS origin_hub,
       h2.hub_name AS dest_hub,
       COUNT(de.event_id) AS event_count
FROM shipments s
INNER JOIN hubs h1 ON s.origin_hub_id = h1.hub_id
INNER JOIN hubs h2 ON s.dest_hub_id = h2.hub_id
LEFT JOIN delivery_events de ON s.shipment_id = de.shipment_id
GROUP BY s.shipment_id, h1.hub_name, h2.hub_name
ORDER BY s.shipment_id;

SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT s.customer_id
    FROM shipments s
    INNER JOIN carriers c ON s.carrier_id = c.carrier_id
    WHERE c.carrier_name IN ('SwiftAir', 'RoadKing')
)
ORDER BY customer_name;

SELECT cu.customer_name
FROM customers cu
WHERE NOT EXISTS (
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = cu.customer_id
          AND s.dest_hub_id = h.hub_id
    )
);

SELECT s.shipment_id,
       c.carrier_name,
       s.shipping_cost
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE EXISTS (
    SELECT 1
    FROM delivery_events de
    WHERE de.shipment_id = s.shipment_id
      AND de.event_type IN ('DELAYED', 'DAMAGED')
)
ORDER BY s.shipment_id;

SELECT c.carrier_name,
       ROUND(AVG(DATEDIFF(s.delivered_date, s.promised_date)), 2) AS avg_delay_days
FROM carriers c
INNER JOIN shipments s ON c.carrier_id = s.carrier_id
GROUP BY c.carrier_id, c.carrier_name
HAVING AVG(DATEDIFF(s.delivered_date, s.promised_date)) > ALL (
    SELECT AVG(DATEDIFF(delivered_date, promised_date))
    FROM shipments
);

SELECT s.shipment_id,
       c.carrier_name,
       s.shipping_cost
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE s.shipping_cost > ANY (
    SELECT s2.shipping_cost
    FROM shipments s2
    INNER JOIN carriers c2 ON s2.carrier_id = c2.carrier_id
    WHERE c2.carrier_name = 'BlueLine'
)
ORDER BY s.shipping_cost DESC;

SELECT h.hub_name,
       s1.shipment_id,
       s1.shipping_cost AS second_highest_cost
FROM shipments s1
INNER JOIN hubs h ON s1.origin_hub_id = h.hub_id
WHERE s1.shipping_cost = (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.origin_hub_id = s1.origin_hub_id
      AND s2.shipping_cost < (
          SELECT MAX(s3.shipping_cost)
          FROM shipments s3
          WHERE s3.origin_hub_id = s1.origin_hub_id
      )
)
ORDER BY h.hub_name;

SELECT DISTINCT s.shipment_id,
       c.carrier_name,
       s.shipping_cost
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
INNER JOIN delivery_events de ON s.shipment_id = de.shipment_id
WHERE de.event_type IN ('DELAYED', 'DAMAGED')
ORDER BY s.shipment_id;

SELECT DISTINCT cu.customer_name
FROM customers cu
INNER JOIN shipments s ON cu.customer_id = s.customer_id
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE c.carrier_name IN ('SwiftAir', 'RoadKing')
ORDER BY cu.customer_name;

/*
output
+-------------+--------------+---------------+------------+
| shipment_id | carrier_name | customer_name | delay_days |
+-------------+--------------+---------------+------------+
|           2 | RoadKing     | Apex Corp     |          4 |
|           3 | RoadKing     | Apex Corp     |          4 |
|          10 | RoadKing     | Sky Traders   |          4 |
|           6 | RoadKing     | Metro Foods   |          3 |
+-------------+--------------+---------------+------------+
+--------+----------+---------+
| hub_id | hub_name | city    |
+--------+----------+---------+
|      4 | East Hub | Kolkata |
+--------+----------+---------+
+--------------+----------------+
| carrier_name | shipment_count |
+--------------+----------------+
| RoadKing     |              4 |
| BlueLine     |              3 |
| SwiftAir     |              3 |
| SafeCargo    |              0 |
+--------------+----------------+
+-------------+-----------------+-------------+
| employee    | role_title      | supervisor  |
+-------------+-----------------+-------------+
| Rajesh Nair | Operations Head | TOP LEVEL   |
| Priya Menon | Hub Manager     | Rajesh Nair |
| Arjun Rao   | Hub Manager     | Rajesh Nair |
| Sneha Iyer  | Dispatch Lead   | Priya Menon |
| Karan Verma | Dispatch Lead   | Arjun Rao   |
+-------------+-----------------+-------------+
+-------------+------------+-----------+-------------+
| shipment_id | origin_hub | dest_hub  | event_count |
+-------------+------------+-----------+-------------+
|           1 | West Hub   | West Hub  |           1 |
|           2 | West Hub   | North Hub |           2 |
|           3 | West Hub   | South Hub |           1 |
|           4 | West Hub   | East Hub  |           1 |
|           5 | North Hub  | West Hub  |           0 |
|           6 | North Hub  | South Hub |           1 |
|           7 | North Hub  | East Hub  |           0 |
|           8 | South Hub  | West Hub  |           1 |
|           9 | South Hub  | North Hub |           0 |
|          10 | South Hub  | East Hub  |           1 |
+-------------+------------+-----------+-------------+
+---------------+
| customer_name |
+---------------+
| Apex Corp     |
| Metro Foods   |
| Sky Traders   |
| Zen Retail    |
+---------------+
+---------------+
| customer_name |
+---------------+
| Apex Corp     |
+---------------+
+-------------+--------------+---------------+
| shipment_id | carrier_name | shipping_cost |
+-------------+--------------+---------------+
|           2 | RoadKing     |       1800.00 |
|           3 | RoadKing     |       1500.00 |
|           6 | RoadKing     |       1650.00 |
|          10 | RoadKing     |       1750.00 |
+-------------+--------------+---------------+
+--------------+----------------+
| carrier_name | avg_delay_days |
+--------------+----------------+
| RoadKing     |           3.75 |
+--------------+----------------+
+-------------+--------------+---------------+
| shipment_id | carrier_name | shipping_cost |
+-------------+--------------+---------------+
|           5 | SwiftAir     |       2100.00 |
|           8 | SwiftAir     |       1900.00 |
|           2 | RoadKing     |       1800.00 |
|          10 | RoadKing     |       1750.00 |
|           6 | RoadKing     |       1650.00 |
|           3 | RoadKing     |       1500.00 |
|           9 | BlueLine     |       1400.00 |
|           1 | SwiftAir     |       1200.00 |
|           7 | BlueLine     |       1100.00 |
+-------------+--------------+---------------+
+-----------+-------------+---------------------+
| hub_name  | shipment_id | second_highest_cost |
+-----------+-------------+---------------------+
| North Hub |           6 |             1650.00 |
| South Hub |          10 |             1750.00 |
| West Hub  |           3 |             1500.00 |
+-----------+-------------+---------------------+
+-------------+--------------+---------------+
| shipment_id | carrier_name | shipping_cost |
+-------------+--------------+---------------+
|           2 | RoadKing     |       1800.00 |
|           3 | RoadKing     |       1500.00 |
|           6 | RoadKing     |       1650.00 |
|          10 | RoadKing     |       1750.00 |
+-------------+--------------+---------------+
+---------------+
| customer_name |
+---------------+
| Apex Corp     |
| Metro Foods   |
| Sky Traders   |
| Zen Retail    |
+---------------+

this file solves ten logistics questions using inner, left, right, and self joins plus in, exists, any, and all.
it uses a nested subquery to find the second highest shipping cost for every outbound hub.
it also rewrites two subqueries as joins to compare readability and matching results.
*/
