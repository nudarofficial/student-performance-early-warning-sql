# Student Performance Early-Warning Database (MySQL)

A normalized MySQL database that stores student grades and attendance, calculates weighted grades with SQL, and flags at-risk students for early academic support. It includes fictional sample data, 14 documented SQL queries, an XML document of academic records, and a small PHP viewer that imports and exports XML.

> **How the early-warning label works:** each record is labelled **At Risk** or **On Track** by a fixed SQL rule (weighted grade below 60). The labels are **not** produced by an AI or machine-learning model. The labelled data is structured so that it could be used to train such a model in future.

## Features

- Relational schema with 3 tables, primary keys and foreign keys
- Fictional sample data: 10 students, 10 courses, 20 academic records
- SQL queries that retrieve grades, calculate average and weighted grades, and use `SUM`
- Rule-based At Risk / On Track label added with `ALTER TABLE` and `UPDATE`
- An at-risk support list created with `CREATE TABLE ... AS SELECT`
- Well-formed XML document of student academic records
- Optional PHP viewer: shows the tables, exports records to XML, imports students from XML

## Database schema

```mermaid
erDiagram
    students ||--o{ academic_records : "has"
    courses  ||--o{ academic_records : "has"

    students {
        INT student_id PK
        VARCHAR first_name
        VARCHAR last_name
        VARCHAR email
        VARCHAR major
        INT study_year
    }
    courses {
        INT course_id PK
        VARCHAR course_code
        VARCHAR course_name
        INT credit_hours
        VARCHAR instructor
    }
    academic_records {
        INT record_id PK
        INT student_id FK
        INT course_id FK
        VARCHAR semester
        DECIMAL attendance_rate
        DECIMAL assignment_score
        DECIMAL midterm_score
        DECIMAL final_exam_score
        VARCHAR performance_status
    }
```

| Table | Stores | Primary key | Foreign keys |
|---|---|---|---|
| `students` | One row per student | `student_id` | None |
| `courses` | One row per course | `course_id` | None |
| `academic_records` | One row per student per course | `record_id` | `student_id` → `students`, `course_id` → `courses` |

One student has many academic records, and one course has many academic records. `academic_records` links the two, so student and course details are stored only once.

**Data types:** `INT` for IDs and whole numbers, `VARCHAR(n)` for text, and `DECIMAL(5,2)` for attendance and scores (for example `87.50`). `performance_status VARCHAR(20)` is added by a query (see below).

## How the at-risk label works

1. Weighted grade = assignment × 0.30 + midterm × 0.30 + final exam × 0.40
2. Weighted grade below 60 → `At Risk`; 60 or above → `On Track`

```sql
UPDATE academic_records
SET performance_status = 'At Risk'
WHERE assignment_score * 0.30 + midterm_score * 0.30 + final_exam_score * 0.40 < 60;
```

## Example queries and output

All output below is copied from a test run of the scripts in this repository.

**Total and average final exam score of student 1001** (Query 7)

```sql
SELECT SUM(final_exam_score) AS total_final_score,
       SUM(final_exam_score) / 2 AS average_final_score
FROM academic_records
WHERE student_id = 1001;
```

| total_final_score | average_final_score |
|---|---|
| 177.00 | 88.500000 |

**Total credit hours of all courses** (Query 8): `29`

**Weighted grade** (Query 6, selected rows)

| record_id | student_id | course_id | weighted_grade |
|---|---|---|---|
| 1 | 1001 | 101 | 90.0000 |
| 2 | 1001 | 102 | 86.7000 |
| 5 | 1003 | 104 | 48.9000 |
| 6 | 1003 | 106 | 46.6000 |

**At-risk support list** (Query 12: `SELECT * FROM at_risk_records;`)

| record_id | student_id | course_id | attendance_rate | assignment_score | midterm_score | final_exam_score |
|---|---|---|---|---|---|---|
| 5 | 1003 | 104 | 62.00 | 55.00 | 48.00 | 45.00 |
| 6 | 1003 | 106 | 58.00 | 50.00 | 52.00 | 40.00 |
| 10 | 1005 | 108 | 72.00 | 68.00 | 58.00 | 55.00 |
| 13 | 1007 | 103 | 55.00 | 45.00 | 50.00 | 42.00 |
| 14 | 1007 | 104 | 65.00 | 60.00 | 55.00 | 58.00 |

**Result:** 5 of 20 records (3 students) are At Risk and 15 are On Track. In this sample, every at-risk record has attendance of 72% or lower and a midterm score of 58 or lower.

## XML document

`xml/student_academic_records.xml` holds the records of 5 students (10 course records), with values matching the database. Each `<student>` has its ID as an attribute, and each `<course>` holds the scores, weighted grade and status:

```xml
<student id="1003">
    <first_name>Omar</first_name>
    <last_name>Khalid</last_name>
    ...
    <courses>
        <course code="CS101">
            ...
            <attendance_rate>62.00</attendance_rate>
            ...
            <midterm_score>48.00</midterm_score>
            ...
            <weighted_grade>48.9</weighted_grade>
            <performance_status>At Risk</performance_status>
        </course>
        ...
```

The file is well-formed: one root element, every tag closed and properly nested, and all attribute values quoted.

## Project structure

```
student-performance-early-warning-sql/
├── student_performance_db.sql      # combined copy of the three sql/ files, for one-step import
├── sql/
│   ├── 01_schema.sql               # database, tables, keys
│   ├── 02_sample_data.sql          # fictional sample data
│   └── 03_queries.sql              # 14 queries
├── xml/
│   └── student_academic_records.xml
├── web/                            # optional PHP viewer
│   ├── db.php
│   ├── index.php
│   ├── import.php
│   ├── export.php
│   ├── style.css
│   └── sample_students.xml         # 3 fictional students for testing the import
└── docs/
    └── screenshot-web-viewer.png
```

The three files in `sql/` are the source. `student_performance_db.sql` is the same SQL joined into one file.

## Getting started

**Requirements:** MySQL or MariaDB (for example through XAMPP) and phpMyAdmin or MySQL Workbench.

1. Start MySQL (in XAMPP: start **MySQL**).
2. Run the SQL, using either option:
   - **One step:** in phpMyAdmin, open **Import** and choose `student_performance_db.sql`.
   - **Step by step:** run `sql/01_schema.sql`, then `sql/02_sample_data.sql`, then `sql/03_queries.sql`.
3. The database `student_performance_db` now has 4 tables: `students`, `courses`, `academic_records` and `at_risk_records`.

**Running it again:** `CREATE DATABASE` stops if the database already exists. Run `DROP DATABASE student_performance_db;` first.

**MySQL Workbench:** Workbench's *Safe Updates* setting blocks `UPDATE` statements whose `WHERE` does not use a key column, which affects the two labelling updates in Query 11. Turn it off under *Edit → Preferences → SQL Editor*, then reconnect. phpMyAdmin does not use this setting.

## Web viewer (optional)

![PHP viewer showing the students and academic records tables](docs/screenshot-web-viewer.png)

1. Copy the files in `web/` to `C:\xampp\htdocs\my_project` and start **Apache** and **MySQL** in XAMPP.
2. If your MySQL `root` user has a password, add it to `$password` in `db.php`.
3. Open `http://localhost/my_project/index.php`.

- **Export:** downloads `academic_records.xml` with all academic records.
- **Import:** upload `sample_students.xml` to add 3 students. Importing the same file twice is rejected, because `student_id` is a primary key.

The viewer is meant for local use only: it connects as `root` and has no login. It needs PHP 8.1 or newer, because the import relies on PHP reporting database errors (such as a duplicate `student_id`) as exceptions.

## Using the data for machine learning

The labelled table can serve as a starting dataset for an early-warning model:

- **Inputs available mid-semester:** `attendance_rate`, `assignment_score`, `midterm_score` (from `academic_records`), `study_year` (from `students`) and `credit_hours` (from `courses`)
- **Target:** `performance_status`

`final_exam_score` is used only to create the label, not as an input, because it is not known until the end of the semester. No model is trained in this repository.

## Limitations

- The sample is small (20 records) and fictional; it shows the structure, not real patterns.
- Query 7 divides the total by 2 because every sample student has exactly 2 courses; it does not generalize to other course counts.
- Nothing prevents the same student being enrolled twice in the same course and semester.
- `at_risk_records` is a snapshot created with `CREATE TABLE ... AS SELECT`: it does not update when `academic_records` changes.

## Tested with

MariaDB 10.11 and PHP 8.3. Not yet tested on Oracle MySQL 8 or in MySQL Workbench.
