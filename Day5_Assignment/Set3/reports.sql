USE hospital_records;

INSERT INTO patient (patient_name, address, phone)
VALUES ('Dev Sharma', '30 Malviya Nagar, Jaipur', '9111200007');

UPDATE visit
SET status = 'CLOSED'
WHERE visit_id = 1;

UPDATE billing
SET bill_status = 'PAID'
WHERE visit_id = 1;

DELETE FROM patient
WHERE phone = '9111200007';

SELECT p.patient_name, v.visit_date, d.doctor_name, v.diagnosis, v.status, b.bill_amount, b.bill_status
FROM visit v
JOIN patient p ON v.patient_id = p.patient_id
JOIN doctor d ON v.doctor_id = d.doctor_id
JOIN billing b ON v.visit_id = b.visit_id
WHERE v.visit_date BETWEEN '2026-10-01' AND '2026-10-31'
ORDER BY v.visit_date;

SELECT dept.department_name, doc.doctor_name, doc.specialization
FROM department dept
JOIN doctor doc ON dept.department_id = doc.department_id
ORDER BY dept.department_name, doc.doctor_name;

DROP DATABASE IF EXISTS hospital_demo;
CREATE DATABASE hospital_demo;
USE hospital_demo;

CREATE TABLE temp_notes (
    note_id INT PRIMARY KEY AUTO_INCREMENT,
    note_text VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

INSERT INTO temp_notes (note_text) VALUES ('Follow up after 7 days');

RENAME TABLE temp_notes TO visit_notes;
SHOW TABLES;
SELECT * FROM visit_notes;

DROP DATABASE hospital_demo;
CREATE DATABASE hospital_demo;
USE hospital_demo;
SHOW TABLES;
DROP DATABASE hospital_demo;

/*
output
+--------------+------------+------------------+---------------------+--------+-------------+-------------+
| patient_name | visit_date | doctor_name      | diagnosis           | status | bill_amount | bill_status |
+--------------+------------+------------------+---------------------+--------+-------------+-------------+
| Rahul Verma  | 2026-10-05 | Dr. Arvind Kumar | High Blood Pressure | CLOSED |     1200.00 | PAID        |
| Sneha Iyer   | 2026-10-12 | Dr. Suresh Nair  | Knee Sprain         | OPEN   |      850.50 | OPEN        |
| Arjun Das    | 2026-10-19 | Dr. Pooja Menon  | Seasonal Fever      | OPEN   |      500.00 | OPEN        |
| Nisha Roy    | 2026-10-25 | Dr. Arvind Kumar | Routine Heart Check | OPEN   |      950.00 | OPEN        |
+--------------+------------+------------------+---------------------+--------+-------------+-------------+
+-----------------+------------------+------------------+
| department_name | doctor_name      | specialization   |
+-----------------+------------------+------------------+
| Cardiology      | Dr. Arvind Kumar | Heart Specialist |
| Cardiology      | Dr. Kavita Rao   | Cardiac Surgeon  |
| Neurology       | Dr. Vivek Joshi  | Neurologist      |
| Orthopedics     | Dr. Suresh Nair  | Bone Specialist  |
| Pediatrics      | Dr. Pooja Menon  | Child Specialist |
+-----------------+------------------+------------------+
+-------------------------+
| Tables_in_hospital_demo |
+-------------------------+
| visit_notes             |
+-------------------------+
+---------+------------------------+
| note_id | note_text              |
+---------+------------------------+
|       1 | Follow up after 7 days |
+---------+------------------------+

this file inserts, updates, and deletes sample hospital records and marks one visit closed and paid.
it retrieves all patients who visited in october 2026 and lists all doctors by department.
it also creates a demo database, renames a table, and drops and recreates the demo database.
*/
