USE airline_booking;

SELECT f.flight_code,
       b.passenger_name,
       b.fare,
       RANK() OVER (PARTITION BY b.flight_id ORDER BY b.fare DESC) AS fare_rank,
       DENSE_RANK() OVER (PARTITION BY b.flight_id ORDER BY b.fare DESC) AS fare_dense_rank
FROM bookings b
INNER JOIN flights f ON b.flight_id = f.flight_id
ORDER BY f.flight_code, b.fare DESC, b.passenger_name;

WITH flight_bookings AS (
    SELECT b.booking_id,
           b.flight_id,
           f.flight_code,
           b.passenger_name,
           b.fare
    FROM bookings b
    INNER JOIN flights f ON b.flight_id = f.flight_id
)
SELECT flight_code,
       booking_id,
       passenger_name,
       fare,
       SUM(fare) OVER (PARTITION BY flight_id ORDER BY booking_id) AS running_revenue
FROM flight_bookings
ORDER BY flight_code, booking_id;

SELECT f.flight_code,
       b.passenger_name,
       b.fare
FROM bookings b
INNER JOIN flights f ON b.flight_id = f.flight_id
WHERE b.fare > (
    SELECT AVG(b2.fare)
    FROM bookings b2
    WHERE b2.flight_id = b.flight_id
)
ORDER BY f.flight_code, b.fare DESC;

/*
output
+-------------+----------------+---------+-----------+-----------------+
| flight_code | passenger_name | fare    | fare_rank | fare_dense_rank |
+-------------+----------------+---------+-----------+-----------------+
| AI-101      | Aarav Patel    | 7500.00 |         1 |               1 |
| AI-101      | Meera Nair     | 6000.00 |         2 |               2 |
| AI-101      | Diya Menon     | 5500.00 |         3 |               3 |
| AI-101      | Rohan Verma    | 5500.00 |         3 |               3 |
| AI-101      | Sneha Iyer     | 4200.00 |         5 |               4 |
| AI-202      | Kabir Joshi    | 3800.00 |         1 |               1 |
| AI-202      | Ananya Sen     | 3200.00 |         2 |               2 |
| AI-202      | Vikram Rao     | 3200.00 |         2 |               2 |
+-------------+----------------+---------+-----------+-----------------+
+-------------+------------+----------------+---------+-----------------+
| flight_code | booking_id | passenger_name | fare    | running_revenue |
+-------------+------------+----------------+---------+-----------------+
| AI-101      |          1 | Aarav Patel    | 7500.00 |         7500.00 |
| AI-101      |          2 | Diya Menon     | 5500.00 |        13000.00 |
| AI-101      |          3 | Rohan Verma    | 5500.00 |        18500.00 |
| AI-101      |          4 | Sneha Iyer     | 4200.00 |        22700.00 |
| AI-101      |          8 | Meera Nair     | 6000.00 |        28700.00 |
| AI-202      |          5 | Kabir Joshi    | 3800.00 |         3800.00 |
| AI-202      |          6 | Ananya Sen     | 3200.00 |         7000.00 |
| AI-202      |          7 | Vikram Rao     | 3200.00 |        10200.00 |
+-------------+------------+----------------+---------+-----------------+
+-------------+----------------+---------+
| flight_code | passenger_name | fare    |
+-------------+----------------+---------+
| AI-101      | Aarav Patel    | 7500.00 |
| AI-101      | Meera Nair     | 6000.00 |
| AI-202      | Kabir Joshi    | 3800.00 |
+-------------+----------------+---------+

this file ranks passengers per flight with rank and dense_rank to show tie handling.
it uses a cte and sum over partition by order by to print running revenue per flight.
it ends with a correlated subquery listing passengers paying above their flight average fare.
*/
