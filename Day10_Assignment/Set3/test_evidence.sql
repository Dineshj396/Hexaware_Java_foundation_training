USE hospital_capacity;

INSERT INTO admissions (ward_id, patient_name, admit_date, status)
VALUES (2, 'Rohan Verma', '2026-12-30', 'ADMITTED');

UPDATE admissions
SET status = 'DISCHARGED'
WHERE admission_id = 3;

DELETE FROM admissions
WHERE admission_id = 3;

SELECT * FROM wards ORDER BY ward_id;
SELECT audit_id, admission_id, action_type, old_status, new_status
FROM admission_audit
ORDER BY audit_id;

INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES
(1, 'Sneha Iyer', '2026-12-31', 'ADMITTED'),
(1, 'Kabir Joshi', '2026-12-31', 'ADMITTED');

SELECT * FROM wards ORDER BY ward_id;
SELECT * FROM admissions ORDER BY admission_id;
SELECT COUNT(*) AS total_audit_rows FROM admission_audit;

/*
output
+---------+-----------+----------+---------------+
| ward_id | ward_name | capacity | occupied_beds |
+---------+-----------+----------+---------------+
|       1 | ICU       |        2 |             1 |
|       2 | General   |        3 |             1 |
+---------+-----------+----------+---------------+
+----------+--------------+-------------+------------+------------+
| audit_id | admission_id | action_type | old_status | new_status |
+----------+--------------+-------------+------------+------------+
|        1 |            3 | INSERT      | NULL       | ADMITTED   |
|        2 |            3 | UPDATE      | ADMITTED   | DISCHARGED |
|        3 |            3 | DELETE      | DISCHARGED | NULL       |
+----------+--------------+-------------+------------+------------+
ERROR 1644 (45000) at line 18: Ward is at full bed capacity
+---------+-----------+----------+---------------+
| ward_id | ward_name | capacity | occupied_beds |
+---------+-----------+----------+---------------+
|       1 | ICU       |        2 |             1 |
|       2 | General   |        3 |             1 |
+---------+-----------+----------+---------------+
+--------------+---------+--------------+------------+----------+
| admission_id | ward_id | patient_name | admit_date | status   |
+--------------+---------+--------------+------------+----------+
|            1 |       1 | Aarav Patel  | 2026-12-28 | ADMITTED |
|            2 |       2 | Diya Menon   | 2026-12-29 | ADMITTED |
+--------------+---------+--------------+------------+----------+
+------------------+
| total_audit_rows |
+------------------+
|                3 |
+------------------+

this file tests insert, discharge update, and delete on admissions and checks audit rows and bed counts.
it then runs a multi row insert trying to admit two patients into icu when only one bed is free.
the trigger rejects the second row and innodb rolls back both inserts leaving wards and audits unchanged.
*/
