USE hospital_records;

INSERT INTO department (department_name, floor_no) VALUES
('Cardiology', 2),
('Orthopedics', 3),
('Pediatrics', 1),
('Neurology', 4);

INSERT INTO doctor (doctor_name, specialization, department_id) VALUES
('Dr. Arvind Kumar', 'Heart Specialist', 1),
('Dr. Kavita Rao', 'Cardiac Surgeon', 1),
('Dr. Suresh Nair', 'Bone Specialist', 2),
('Dr. Pooja Menon', 'Child Specialist', 3),
('Dr. Vivek Joshi', 'Neurologist', 4);

INSERT INTO patient (patient_name, address, phone) VALUES
('Rahul Verma', '15 MG Road, Pune', '9111200001'),
('Sneha Iyer', '22 Adyar, Chennai', '9111200002'),
('Arjun Das', '8 Salt Lake, Kolkata', '9111200003'),
('Maya Singh', '40 Civil Lines, Delhi', '9111200004'),
('Kiran Patel', '12 Navrangpura, Ahmedabad', '9111200005'),
('Nisha Roy', '71 Jayanagar, Bengaluru', '9111200006');

INSERT INTO visit (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-10-05', 'High Blood Pressure', 'Amlodipine 5mg daily'),
(2, 3, '2026-10-12', 'Knee Sprain', 'Rest and Ice Pack'),
(3, 4, '2026-10-19', 'Seasonal Fever', 'Paracetamol 500mg'),
(4, 2, '2026-11-03', 'Chest Discomfort', 'ECG and Aspirin 75mg'),
(5, 5, '2026-11-15', 'Migraine', 'Sumatriptan 50mg'),
(6, 1, '2026-10-25', 'Routine Heart Check', 'Vitamins and Walk');

INSERT INTO billing (visit_id, bill_amount) VALUES
(1, 1200.00),
(2, 850.50),
(3, 500.00),
(4, 3500.00),
(5, 1800.00),
(6, 950.00);

SELECT 'department' AS table_name, COUNT(*) AS row_count FROM department
UNION ALL
SELECT 'doctor', COUNT(*) FROM doctor
UNION ALL
SELECT 'patient', COUNT(*) FROM patient
UNION ALL
SELECT 'visit', COUNT(*) FROM visit
UNION ALL
SELECT 'billing', COUNT(*) FROM billing;

/*
output
+------------+-----------+
| table_name | row_count |
+------------+-----------+
| department |         4 |
| doctor     |         5 |
| patient    |         6 |
| visit      |         6 |
| billing    |         6 |
+------------+-----------+

this file loads sample departments, doctors, patients, visits, and billing rows.
omitted status columns automatically take the default value of open.
the final query prints each table row count to verify all inserts succeeded.
*/
