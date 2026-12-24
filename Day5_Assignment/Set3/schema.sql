DROP DATABASE IF EXISTS hospital_records;
CREATE DATABASE hospital_records;
USE hospital_records;

CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL UNIQUE,
    floor_no INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doctor_department FOREIGN KEY (department_id)
        REFERENCES department (department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE visit (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(150) NOT NULL,
    prescription VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_visit_date CHECK (visit_date >= '2000-01-01' AND visit_date <= '2035-12-31'),
    CONSTRAINT chk_visit_status CHECK (status IN ('OPEN', 'CLOSED', 'CANCELLED')),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id)
        REFERENCES patient (patient_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id)
        REFERENCES doctor (doctor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    bill_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_bill_amount CHECK (bill_amount >= 0.00),
    CONSTRAINT chk_bill_status CHECK (bill_status IN ('OPEN', 'PAID', 'CANCELLED')),
    CONSTRAINT fk_billing_visit FOREIGN KEY (visit_id)
        REFERENCES visit (visit_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

SHOW TABLES;

/*
output
+----------------------------+
| Tables_in_hospital_records |
+----------------------------+
| billing                    |
| department                 |
| doctor                     |
| patient                    |
| visit                      |
+----------------------------+

this file creates the hospital records database with five normalized innodb tables.
it adds foreign keys linking doctors to departments, visits to patients and doctors, and bills to visits.
it enforces valid visit dates, non-negative bill amounts, and a default status of open.
*/
