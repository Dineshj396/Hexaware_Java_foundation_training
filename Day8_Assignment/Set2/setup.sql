DROP DATABASE IF EXISTS airline_booking;
CREATE DATABASE airline_booking;
USE airline_booking;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_code VARCHAR(15) NOT NULL UNIQUE,
    route VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE seats (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    seat_status VARCHAR(15) NOT NULL DEFAULT 'AVAILABLE',
    UNIQUE (flight_id, seat_no),
    CHECK (seat_status IN ('AVAILABLE', 'BOOKED')),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
) ENGINE=InnoDB;

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    seat_id INT NOT NULL UNIQUE,
    passenger_name VARCHAR(80) NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    booking_date DATE NOT NULL,
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    FOREIGN KEY (seat_id) REFERENCES seats(seat_id)
) ENGINE=InnoDB;

INSERT INTO flights (flight_code, route) VALUES
('AI-101', 'Mumbai-Delhi'),
('AI-202', 'Bengaluru-Chennai');

INSERT INTO seats (flight_id, seat_no, seat_status) VALUES
(1, '1A', 'BOOKED'),
(1, '1B', 'BOOKED'),
(1, '2A', 'BOOKED'),
(1, '2B', 'BOOKED'),
(1, '12A', 'AVAILABLE'),
(2, '3A', 'BOOKED'),
(2, '3B', 'BOOKED'),
(2, '4A', 'BOOKED');

INSERT INTO bookings (flight_id, seat_id, passenger_name, fare, booking_date) VALUES
(1, 1, 'Aarav Patel', 7500.00, '2026-12-20'),
(1, 2, 'Diya Menon', 5500.00, '2026-12-21'),
(1, 3, 'Rohan Verma', 5500.00, '2026-12-22'),
(1, 4, 'Sneha Iyer', 4200.00, '2026-12-23'),
(2, 6, 'Kabir Joshi', 3800.00, '2026-12-20'),
(2, 7, 'Ananya Sen', 3200.00, '2026-12-21'),
(2, 8, 'Vikram Rao', 3200.00, '2026-12-22');

SELECT 'flights' AS table_name, COUNT(*) AS row_count FROM flights
UNION ALL
SELECT 'seats', COUNT(*) FROM seats
UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| flights    |         2 |
| seats      |         8 |
| bookings   |         7 |
+------------+-----------+

this file creates the airline booking database with flights, seats, and bookings tables.
it enforces unique seat numbers per flight and a unique seat_id on bookings to avoid double booking.
it seeds two flights, eight seats, and seven bookings with tied fares for ranking tests.
*/
