DROP DATABASE IF EXISTS hospital_capacity;
CREATE DATABASE hospital_capacity;
USE hospital_capacity;

CREATE TABLE wards (
    ward_id INT PRIMARY KEY AUTO_INCREMENT,
    ward_name VARCHAR(40) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    occupied_beds INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    ward_id INT NOT NULL,
    patient_name VARCHAR(80) NOT NULL,
    admit_date DATE NOT NULL,
    status VARCHAR(15) NOT NULL DEFAULT 'ADMITTED',
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
) ENGINE=InnoDB;

CREATE TABLE admission_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    admission_id INT NOT NULL,
    action_type VARCHAR(15) NOT NULL,
    old_status VARCHAR(15) NULL,
    new_status VARCHAR(15) NULL,
    changed_at DATETIME NOT NULL
) ENGINE=InnoDB;

INSERT INTO wards (ward_name, capacity, occupied_beds) VALUES
('ICU', 2, 1),
('General', 3, 1);

INSERT INTO admissions (ward_id, patient_name, admit_date, status) VALUES
(1, 'Aarav Patel', '2026-12-28', 'ADMITTED'),
(2, 'Diya Menon', '2026-12-29', 'ADMITTED');

SELECT * FROM wards ORDER BY ward_id;

/*
output
+---------+-----------+----------+---------------+
| ward_id | ward_name | capacity | occupied_beds |
+---------+-----------+----------+---------------+
|       1 | ICU       |        2 |             1 |
|       2 | General   |        3 |             1 |
+---------+-----------+----------+---------------+

this file creates the hospital capacity database with wards, admissions, and admission_audit tables.
it seeds two wards with icu holding one free bed and general holding two free beds.
the final query prints initial ward capacities before creating and testing triggers.
*/
