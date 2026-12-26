USE airline_booking;

SELECT seat_id, seat_no, seat_status FROM seats WHERE flight_id = 1 AND seat_no = '12A';

START TRANSACTION;
SELECT seat_id, seat_status
FROM seats
WHERE flight_id = 1 AND seat_no = '12A'
FOR UPDATE;

INSERT INTO bookings (flight_id, seat_id, passenger_name, fare, booking_date)
VALUES (1, 5, 'Meera Nair', 6000.00, '2026-12-26');

UPDATE seats
SET seat_status = 'BOOKED'
WHERE seat_id = 5 AND seat_status = 'AVAILABLE';

COMMIT;

SELECT s.seat_no, s.seat_status, b.passenger_name, b.fare
FROM seats s
INNER JOIN bookings b ON s.seat_id = b.seat_id
WHERE s.flight_id = 1 AND s.seat_no = '12A';

/*
output
+---------+---------+-------------+
| seat_id | seat_no | seat_status |
+---------+---------+-------------+
|       5 | 12A     | AVAILABLE   |
+---------+---------+-------------+
+---------+-------------+
| seat_id | seat_status |
+---------+-------------+
|       5 | AVAILABLE   |
+---------+-------------+
+---------+-------------+----------------+---------+
| seat_no | seat_status | passenger_name | fare    |
+---------+-------------+----------------+---------+
| 12A     | BOOKED      | Meera Nair     | 6000.00 |
+---------+-------------+----------------+---------+

this file books seat 12a on flight ai-101 inside a single innodb transaction.
it locks the seat row with select for update before inserting the booking and updating status.
the final query confirms seat 12a is now booked for meera nair.
*/
