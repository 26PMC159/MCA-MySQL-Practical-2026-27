# CityCare Hospital Database – MySQL Practical

## 1. Practical Overview

| Details | Information |
|---|---|
| Practical Date | 05 December 2026 |
| Student Name | Vrinda P |
| Register Number | 26PMC159 |
| Database Name | citycare_db |
| DBMS | MySQL |
| Tool Used | MySQL Workbench |

## 2. Aim

To create a hospital database using MySQL and understand how SQL constraints maintain data accuracy, consistency, and integrity.

## 3. Problem Statement

A hospital needs to maintain information about its departments, doctors, patients, and appointments.

Without proper database rules, duplicate information, invalid values, and incorrect relationships may occur. Therefore, a relational database is designed using MySQL to store hospital information systematically and maintain data integrity using appropriate constraints.

## 4. Database Design

The database `citycare_db` contains the following tables:

| Table Name | Description |
|---|---|
| department | Stores hospital department details. |
| doctor | Stores doctor information and department details. |
| patient | Stores patient information. |
| appointment | Stores appointment details and connects patients with doctors. |

### 4.1 Creating the Database

The following SQL commands were used to create and select the database:

```sql
CREATE DATABASE citycare_db;
USE citycare_db;
```

### 4.2 Database and Table Creation Screenshots

The database and table creation process was performed using MySQL Workbench.

**Screenshots:**

![alt text](<Screenshot 2026-12-08 221147.png>)
![alt text](<Screenshot 2026-12-08 221428.png>)
![alt text](<Screenshot 2026-12-08 222618.png>)
![alt text](<Screenshot 2026-12-08 222759.png>)
![alt text](<Screenshot 2026-12-08 222931.png>)
![alt text](image.png)
![alt text](image-1.png)
![alt text](image-2.png)
![alt text](image-3.png)

## 5. SQL Constraints Used

The following constraints were implemented to maintain data integrity.

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Uniquely identifies each record in a table. |
| AUTO_INCREMENT | Automatically generates numeric ID values. |
| NOT NULL | Prevents a column from storing NULL values. |
| UNIQUE | Prevents duplicate values in a column. |
| FOREIGN KEY | Establishes relationships between tables. |
| CHECK | Ensures that values satisfy specified conditions. |
| DEFAULT | Assigns a default value when no value is provided. |

### 5.1 Primary Key

A primary key uniquely identifies every record in a table. Duplicate and NULL values are not allowed.

### 5.2 Foreign Key

A foreign key establishes a relationship between two tables and maintains referential integrity.

### 5.3 Unique Constraint

The UNIQUE constraint prevents duplicate values from being inserted into a column, such as a phone number.

### 5.4 Check Constraint

The CHECK constraint ensures that inserted values satisfy a specified condition, such as allowing only valid blood group values.

### 5.5 Default Constraint

The DEFAULT constraint automatically assigns a predefined value when a value is not explicitly provided.

## 6. Inserting Records

Sample records were inserted into the department, doctor, patient, and appointment tables.

The INSERT statements were executed to populate the tables with hospital-related information.

### 6.1 Screenshots – Inserted Records

![alt text](image-4.png)
![alt text](image-5.png)
![alt text](image-6.png)
![alt text](image-7.png)

## 7. Constraint Testing

Different experiments were performed to verify whether the constraints were working correctly.

| Constraint Tested | Experiment | Expected Result |
|---|---|---|
| PRIMARY KEY | Insert a duplicate ID. | Duplicate entry error. |
| NOT NULL | Insert a record without a required value. | NULL value error. |
| UNIQUE | Insert an already existing phone number. | Duplicate entry error (1062). |
| FOREIGN KEY | Insert a record with a non-existing referenced ID. | Foreign key constraint error (1452). |
| CHECK | Insert an invalid blood group value. | CHECK constraint violation (3819). |
| DEFAULT | Insert a record without specifying a default column value. | Default value is assigned. |

These experiments demonstrate how MySQL prevents invalid data from being stored in the database.

**Important Observation:**

An error message during constraint testing does not necessarily indicate a failure of the practical. It shows that the database is successfully preventing invalid data.

### 7.1 Screenshots – Constraint Testing

![alt text](image-8.png)
![alt text](image-9.png)
![alt text](image-10.png)
![alt text](image-11.png)

## 8. Database Verification

The following SQL commands were used to verify the database and its contents.

```sql
USE citycare_db;

SHOW TABLES;

SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;
```

These commands help verify that all tables were created successfully and that the inserted records are available.

## 9. Learning Outcomes

Through this practical, I learned to:

- Create and select a database using MySQL.
- Design a relational database for a hospital management system.
- Create tables with suitable data types.
- Implement PRIMARY KEY and AUTO_INCREMENT.
- Apply NOT NULL and UNIQUE constraints.
- Establish relationships using FOREIGN KEY.
- Validate data using CHECK constraints.
- Assign default values using DEFAULT.
- Insert records into database tables.
- Test constraints using valid and invalid values.
- Understand how MySQL maintains data integrity.

## 10. Conclusion

The CityCare Hospital Database was successfully designed and implemented using MySQL. The practical provided an understanding of database creation, table relationships, record insertion, and the implementation of SQL constraints.

The constraint testing experiments demonstrated how MySQL maintains data accuracy and consistency by preventing duplicate, missing, and invalid data.

## 11. Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system. |
| MySQL Workbench | Writing and executing SQL queries. |
| Windows | Operating system. |

---

**Course:** MCA MySQL Practical (2026–2027)  
**Student:** Vrinda P  
**Register Number:** 26PMC159