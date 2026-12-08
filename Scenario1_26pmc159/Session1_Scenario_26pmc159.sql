/*
CITYCARE HOSPITAL DATABASE
Session 1: Database Design and Implementation
 */

# STEP 1: DATABASE CREATION

CREATE DATABASE citycare_db;

USE citycare_db;


# STEP 2: CREATE DEPARTMENT TABLE

-- Stores hospital department details.
-- department_id is the primary key.
-- department_name must be unique.

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);


# STEP 3: CREATE DOCTOR TABLE

-- Stores doctor details.
-- Each doctor belongs to exactly one department.
-- department_id is a foreign key referencing department.


CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

# STEP 4: CREATE PATIENT TABLE

-- Stores patient information.
-- Phone number must be unique.
-- CHECK constraint restricts blood groups
-- to the eight standard blood groups.

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK ( blood_group IN ('A+', 'A-', 'B+', 'B-','AB+', 'AB-', 'O+', 'O-') )
);

#STEP 5: CREATE APPOINTMENT TABLE

-- Stores appointment details.
-- Each appointment belongs to one patient and one doctor.
-- Default status is Scheduled.

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )
);


# STEP 6: VERIFY TABLE STRUCTURE

SHOW TABLES;
describe Department;
describe doctor;
describe patient;
describe appointment;


# STEP 7: INSERT DEPARTMENT RECORDS

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 4);


# STEP 8: INSERT DOCTOR RECORDS

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@citycare.com', 1),

('MED102', 'Dr. Priya Nair', 'Pediatrician',
 'priya@citycare.com', 2),

('MED103', 'Dr. Rahul Menon', 'Orthopedic Surgeon',
 'rahul@citycare.com', 3);


# STEP 9: INSERT PATIENT RECORDS

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Anjali Thomas', '2002-05-14', '9876543210', 'A+'),

('Vishnu Raj', '1998-09-21', '9876543211', 'B+'),

('Meera Joseph', '2000-12-10', '9876543212', 'O-');


-- STEP 10: INSERT APPOINTMENT RECORDS

-- Appointment status is omitted to test DEFAULT value.

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES
('2026-12-10', '10:30:00', 1, 1),

('2026-12-11', '11:00:00', 2, 2);


-- STEP 11: DISPLAY INSERTED RECORDS

SELECT * FROM department;
select * from doctor;
select * from patient;
select * from appointment;

-- STEP 12: TEST CONSTRAINTS

-- TEST 1:
-- Insert doctor with a department_id that does not exist.
-- EXPECTED ERROR: Foreign key constraint violation.

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED999', 'Dr. Test', 'Neurologist',
 'test@citycare.com', 99);


-- TEST 2:
-- Insert patient with invalid blood group C+.
-- EXPECTED ERROR: CHECK constraint violation.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2001-01-01', '9876543299', 'C+');

-- TEST 3:
-- Insert two patients with the same phone number.
-- EXPECTED ERROR: UNIQUE constraint violation.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Patient One', '2000-01-01', '9876543288', 'A+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Patient Two', '2001-02-02', '9876543288', 'B+');

-- TEST 4:
-- Insert doctor without providing a doctor_name.
-- EXPECTED ERROR: NOT NULL constraint violation.

INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('MED998', 'Dermatologist', 'missing@citycare.com', 1);