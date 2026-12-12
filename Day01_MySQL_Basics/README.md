# Day 01 – MySQL Basics and Constraints

## Overview

This folder contains the SQL practical exercises completed as part of the MCA MySQL Practical course (2026–2027).

The session focuses on understanding MySQL and MySQL Workbench, creating databases and tables, working with different data types, inserting records, and implementing database constraints.

## Learning Objectives

- Understand MySQL Server and MySQL Workbench.
- Execute SQL statements using the SQL Editor.
- Create and select databases.
- Create tables using appropriate data types.
- Understand different database constraints.
- Insert records into tables.
- Test constraints using valid and invalid data.
- Inspect database and table structures.

## Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system |
| MySQL Workbench | Graphical interface for executing SQL |
| Git | Version control |
| GitHub | Online repository for practical records |

## Topics Covered

### 1. Basic MySQL Commands

| Command | Description |
|---|---|
| `SELECT VERSION();` | Displays MySQL version |
| `SHOW DATABASES;` | Lists available databases |
| `CREATE DATABASE` | Creates a new database |
| `USE` | Selects a database |
| `SELECT DATABASE();` | Displays the currently selected database |
| `SHOW TABLES;` | Lists tables in the selected database |

### 2. MySQL Data Types

| Data Type | Description |
|---|---|
| `INT` | Stores integer values |
| `BIGINT` | Stores large integer values |
| `DECIMAL` | Stores exact decimal values |
| `FLOAT` | Stores approximate decimal values |
| `CHAR` | Stores fixed-length character strings |
| `VARCHAR` | Stores variable-length character strings |
| `DATE` | Stores date values |
| `DATETIME` | Stores date and time values |
| `TIME` | Stores time values |
| `TEXT` | Stores long text |

### 3. Database Constraints

| Constraint / Attribute | Purpose |
|---|---|
| `PRIMARY KEY` | Uniquely identifies each record |
| `AUTO_INCREMENT` | Generates IDs automatically |
| `NOT NULL` | Prevents NULL values |
| `UNIQUE` | Prevents duplicate values |
| `DEFAULT` | Assigns a default value |
| `CHECK` | Validates specified conditions |
| `FOREIGN KEY` | Establishes relationships between tables |

### 4. Tables Created

**Database:** `college_db`

- **department** – Stores department information.
- **student** – Stores student details and department references.
- **course** – Stores course information.

## Folder Structure

```text
Day1_MySQL_Basics/
│
├── 01_database_creation.sql
├── 02_department_table.sql
├── 03_student_table.sql
├── 04_course_table.sql
├── 05_constraint_testing.sql
├── Session1_MySQL_26PMC159.sql
└── README.md
```

## SQL Files Description

| File Name | Description |
|---|---|
| `01_database_creation.sql` | Creates and selects the college database |
| `02_department_table.sql` | Creates the department table |
| `03_student_table.sql` | Creates the student table with constraints |
| `04_course_table.sql` | Creates the course table |
| `05_constraint_testing.sql` | Tests different database constraints |
| `Session1_MySQL_26PMC159.sql` | Contains Session 1 SQL practical exercises |

## Practical Verification

The following SQL commands are used to verify database and table creation:

```sql
SHOW DATABASES;

USE college_db;

SHOW TABLES;

DESCRIBE department;

DESCRIBE student;

DESCRIBE course;
```

## Learning Outcome

Gained practical experience in:

- Creating and managing databases.
- Creating tables using appropriate data types.
- Implementing database constraints.
- Inserting records into tables.
- Testing valid and invalid data.
- Inspecting database and table structures using MySQL Workbench.


## Course Information

| Detail | Information |
|---|---|
| Course | Master of Computer Applications (MCA) |
| Academic Year | 2026–2027 |
| Session | Day 01 – MySQL Basics and Constraints |
| Practical | MCA MySQL Practical |



# Day 01 – Session1_MySql_26pmc159

## Overview

This folder contains the SQL practical exercise completed as part of the MCA MySQL Practical course (2026–2027).

The session focuses on creating a Library database named `library_db` and designing the `book` and `member` tables using appropriate data types and database constraints.

## Aim

To create a Library database in MySQL and understand how to create tables using primary keys, auto-increment, unique, not null, default, and check constraints.

## Learning Objectives

- Create and select a database in MySQL.
- Create tables using appropriate data types.
- Understand PRIMARY KEY and AUTO_INCREMENT.
- Implement NOT NULL and UNIQUE constraints.
- Apply CHECK constraints to validate data.
- Use DEFAULT constraints to assign default values.
- Inspect database and table structures using MySQL commands.

## Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system |
| MySQL Workbench | Graphical interface for executing SQL |
| Git | Version control |
| GitHub | Online repository for practical records |

## Topics Covered

### 1. Database Creation

| Command | Description |
|---|---|
| `CREATE DATABASE library_db;` | Creates the Library database |
| `USE library_db;` | Selects the Library database |
| `SHOW TABLES;` | Displays all tables in the database |

### 2. MySQL Data Types

| Data Type | Description |
|---|---|
| `INT` | Stores integer values |
| `VARCHAR(100)` | Stores variable-length character strings |
| `VARCHAR(20)` | Stores short character strings |
| `DECIMAL(10,2)` | Stores exact decimal values |

### 3. Database Constraints

| Constraint | Purpose |
|---|---|
| `PRIMARY KEY` | Uniquely identifies each record |
| `AUTO_INCREMENT` | Generates ID values automatically |
| `NOT NULL` | Prevents NULL values |
| `UNIQUE` | Prevents duplicate values |
| `CHECK` | Validates specified conditions |
| `DEFAULT` | Assigns a default value |

### 4. Tables Created

**Database:** `library_db`

**Book Table:**
- `book_id` – Unique book identification number.
- `title` – Stores the book title.
- `isbn` – Stores the unique ISBN number.
- `price` – Stores the book price and checks that it is greater than zero.
- `publication_year` – Stores the publication year and ensures it is 1900 or later.

**Member Table:**
- `member_id` – Unique member identification number.
- `member_name` – Stores the member's name.
- `email` – Stores the unique email address.
- `membership_type` – Stores the membership type with a default value of Regular.
- `age` – Stores the member's age and ensures it is at least 18.

## Folder Structure

```text
Day01_Library_Database/
│
├── library_database.sql
└── README.md
```

## SQL Files Description

| File Name | Description |
|---|---|
| `library_database.sql` | Creates the library database, book table and member table with appropriate constraints |
| `README.md` | Documents the practical overview, database structure, topics and learning outcomes |

## Practical Verification

The following SQL commands are used to verify database and table creation:

```sql
SHOW DATABASES;

USE library_db;

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;
```

## Learning Outcome

Gained practical experience in:

- Creating and selecting a database.
- Creating book and member tables.
- Choosing appropriate MySQL data types.
- Implementing primary key and auto-increment constraints.
- Applying NOT NULL and UNIQUE constraints.
- Using CHECK constraints for data validation.
- Applying DEFAULT values.
- Inspecting table structures using DESCRIBE.

## Course Information

| Detail | Information |
|---|---|
| Course | Master of Computer Applications (MCA) |
| Academic Year | 2026–2027 |
| Session | Day 01 – MySQL Basics |
| Practical | Library Database Creation |
| Database | `library_db` |
| Technology | MySQL |
| Student | Vrinda P |
| Register Number | 26PMC159 |
| Date | 02-12-2026 |




# Extended DDL Assignment - CO1_11-12-2026
# 13A – Extended DDL Assignment (TRUNCATE and DROP TABLE)

## Overview

This folder contains the Extended DDL Assignment exercises completed as part of the MCA MySQL Practical course (2026–2027).

The session focuses on understanding TRUNCATE TABLE and DROP TABLE operations, modifying existing table structures using ALTER TABLE, creating indexes, and maintaining referential integrity using foreign key constraints.

## Learning Objectives

- Understand the purpose of TRUNCATE TABLE and DROP TABLE.
- Create copies of existing tables.
- Remove all records using TRUNCATE.
- Understand the differences between DELETE and TRUNCATE.
- Understand how foreign key constraints affect TRUNCATE and DROP operations.
- Create and delete tables using DROP TABLE.
- Use DROP TABLE IF EXISTS.
- Modify existing table structures using ALTER TABLE.
- Create indexes to improve data retrieval.
- Add and rename columns in existing tables.
- Reset AUTO_INCREMENT counters.
- Understand the importance of referential integrity.

## Software Requirements

| Software | Purpose |
|---|---|
| MySQL Community Server | Database management system |
| MySQL Workbench | Graphical interface for executing SQL |
| Git | Version control |
| GitHub | Online repository for practical records |

## Topics Covered

### 1. TRUNCATE TABLE

| Command | Description |
|---|---|
| `CREATE TABLE AS SELECT` | Creates a copy of an existing table |
| `INSERT INTO` | Inserts records into a table |
| `TRUNCATE TABLE` | Removes all records while preserving table structure |
| `SELECT COUNT(*)` | Counts the total number of records |



### 2. DELETE vs TRUNCATE

| Operation | Description |
|---|---|
| `DELETE FROM` | Removes selected or all records using an optional WHERE clause |
| `TRUNCATE TABLE` | Removes all records without using a WHERE clause |
| AUTO_INCREMENT | TRUNCATE resets the counter, whereas DELETE normally does not |
| Rollback | DELETE can be rolled back within a transaction; TRUNCATE causes an implicit commit in MySQL |

### 3. TRUNCATE with FOREIGN KEY Constraints

- Understand parent and child table relationships.
- Test TRUNCATE on a referenced parent table.
- Identify MySQL Error Code 1701.
- Understand why MySQL prevents truncating referenced tables.
- Learn safe methods to remove dependent records.

### 4. DROP TABLE

| Command | Description |
|---|---|
| `CREATE TABLE` | Creates a new table |
| `DROP TABLE` | Permanently deletes a table and its structure |
| `DROP TABLE IF EXISTS` | Drops a table only if it exists |
| `SHOW TABLES` | Displays available tables |

### 5. ALTER TABLE Operations

| Command | Description |
|---|---|
| `DESCRIBE` | Displays the structure of a table |
| `CREATE INDEX` | Creates an index on a specified column |
| `ALTER TABLE ADD COLUMN` | Adds a new column to an existing table |
| `ALTER TABLE RENAME COLUMN` | Renames an existing column |

### 6. AUTO_INCREMENT Reset

- Remove all records from the book table.
- Reset the AUTO_INCREMENT counter using TRUNCATE.
- Verify the total record count using COUNT(*).
- Understand why TRUNCATE is preferable to DELETE when resetting a table for fresh testing.

### 7. ALTER TABLE vs DROP TABLE

- Understand why ALTER TABLE is preferred for modifying existing production tables.
- Preserve existing records and database relationships.
- Identify situations where dropping and recreating a table is acceptable.

## Tables Used

**Databases:** `college_db` and `library_db`

- **department** – Stores department information.
- **student** – Stores student details and department references.
- **department_copy** – Stores a copy of department records for TRUNCATE testing.
- **temp_test** – Temporary test table used for DROP TABLE operations.
- **book** – Stores book information and is used for indexing and ALTER TABLE operations.
- **member** – Stores library member information.

## SQL Files Description

| File Name | Description |
|---|---|
| `CO1_11-12-2026.sql` | Contains the SQL practical exercises for TRUNCATE, DROP TABLE, indexing and ALTER TABLE operations |
| `README.md` | Documents the practical overview, topics, commands and learning outcomes |



## Learning Outcome

Gained practical experience in:

- Creating copies of existing tables.
- Removing all records using TRUNCATE.
- Understanding DELETE and TRUNCATE differences.
- Handling foreign key constraints.
- Dropping tables safely.
- Using DROP TABLE IF EXISTS.
- Creating indexes in MySQL.
- Adding and renaming table columns.
- Resetting AUTO_INCREMENT counters.
- Maintaining referential integrity.
- Choosing appropriate DDL commands for database management.

## Course Information

| Detail | Information |
|---|---|
| Course | Master of Computer Applications (MCA) |
| Academic Year | 2026–2027 |
| Session | 13A – Extended DDL Assignment |
| Practical | MCA MySQL Practical |
| Technology | MySQL |
| Register Number | 26PMC159 |