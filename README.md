# SQL_final-project

AYUSH JIVANI


SQL


repositories link :https://github.com/ayushjivani082/SQL_final-project/tree/9a13bb8ba0f1ea3717f387d50ebd1f6bc85605cb/SQL_final%20project


video link:https://drive.google.com/file/d/1ZmrbITjWe9KSRyMHSgpOW5AGucB4kBVe/view?usp=drive_link

# 🎓 University Course Management System

A simple SQL project for managing university students, courses, instructors, enrollments, and departments. This project is made with **MySQL** and covers the 16 queries given in the final-project assignment.

---

## 📌 Project Objective

To create a relational database and use SQL operations to store and retrieve university information. The project demonstrates CRUD operations, filtering, sorting, aggregate functions, joins, a subquery, date and string functions, a window function, and the `CASE` expression.

## 🛠️ Tools Used

- **Database:** MySQL
- **Editor:** MySQL Workbench
- **Language:** SQL

## 🗂️ Database Tables

| No. | Table | Purpose | Records |
|---:|---|---|---:|
| 1 | `Students` | Student details | 8 |
| 2 | `Courses` | University course details | 8 |
| 3 | `Instructors` | Instructor details and salary | 8 |
| 4 | `Enrollments` | Student-course enrollment details | 8 |
| 5 | `Departments` | Department details | 8 |

**Total:** 5 tables and 40 records.

## 🔗 Database Relationship Chart

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : has
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : receives

    DEPARTMENTS {
        INT DepartmentID PK
        VARCHAR DepartmentName
    }
    STUDENTS {
        INT StudentID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        DATE BirthDate
        DATE EnrollmentDate
    }
    COURSES {
        INT CourseID PK
        VARCHAR CourseName
        INT DepartmentID FK
        INT Credits
    }
    INSTRUCTORS {
        INT InstructorID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        INT DepartmentID FK
        DECIMAL Salary
    }
    ENROLLMENTS {
        INT EnrollmentID PK
        INT StudentID FK
        INT CourseID FK
        DATE EnrollmentDate
    }
```

## 🔄 Project Workflow Chart

```mermaid
flowchart TD
    A([Start]) --> B[Create Database]
    B --> C[Create 5 Tables]
    C --> D[Insert 8 Records in Each Table]
    D --> E[Display Table Records]
    E --> F[Perform CRUD Operations]
    F --> G[Run Assignment Queries 2 to 16]
    G --> H[View Query Results]
    H --> I([End])
```

## 📚 SQL Topics Covered

| SQL Topic | Used in |
|---|---|
| Database and table creation | Database setup |
| Primary Key and Foreign Key | Table relationships |
| INSERT, SELECT, UPDATE, DELETE | Query 1 (CRUD) |
| WHERE and LIMIT | Queries 2 and 3 |
| JOIN | Queries 3, 8, 9, 10 and 11 |
| GROUP BY and HAVING | Queries 4, 5 and 9 |
| Aggregate functions (`COUNT`, `AVG`, `MAX`) | Queries 4, 7, 8 and 9 |
| `DISTINCT` | Queries 4, 6, 9 and 12 |
| Subquery | Query 12 |
| Date function (`YEAR`) | Query 13 |
| String function (`CONCAT`) | Query 14 |
| Window function (`OVER`) | Query 15 |
| `CASE` expression | Query 16 |

## ✅ Assignment: 16 Queries

1. **CRUD Operations:** Insert, display, update, and delete temporary records in all five tables.
2. **Students After 2022:** Retrieve students whose enrollment date is after 2022.
3. **Mathematics Courses:** Display up to five courses offered by the Mathematics department.
4. **Students in Each Course:** Count enrolled students and show courses with more than five students.
5. **Both Courses:** Find students enrolled in both Introduction to SQL and Data Structures.
6. **Either Course:** Find students enrolled in Introduction to SQL or Data Structures.
7. **Average Credits:** Calculate the average credits of all courses.
8. **Maximum Instructor Salary:** Find the highest instructor salary in Computer Science.
9. **Department-wise Students:** Count students enrolled in courses offered by each department.
10. **INNER JOIN:** Display students with their corresponding courses.
11. **LEFT JOIN:** Display all students and their corresponding courses, if available.
12. **Subquery:** Find students enrolled in courses having more than 10 students.
13. **Enrollment Year:** Extract the year from each student's enrollment date.
14. **Instructor Full Name:** Join the instructor's first and last name using `CONCAT()`.
15. **Running Total:** Calculate the running count of course enrollments using a window function.
16. **Senior or Junior:** Use `CASE` to label a student as Senior when the enrollment date is more than four years before the current date; otherwise label the student Junior.

## ▶️ How to Run the Project

1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Open `University_Course_Management_System.sql`.
3. If the database already exists, do not run the `CREATE DATABASE` statement again. Select the existing database in the SCHEMAS panel, or use:

   ```sql
   USE University_Course_Management;
   ```

4. If the tables and records have already been created, do not run the complete script again because the table creation and insert statements may report that the objects or records already exist.
5. Run the required statements in order and check the result grid after each SELECT query.

## 📝 Notes

- Indian names are used for the sample students and instructors.
- Each of the five tables contains eight sample records in the supplied SQL script.
- The `Salary` column is included in `Instructors` because Query 8 asks for the maximum instructor salary.
- Query 1 uses temporary records with ID `99` and deletes them after testing CRUD operations, so the original sample records remain unchanged.
- **Query 12 result note:** The supplied `Enrollments` table has only eight records in total. Therefore, no course can have more than ten enrolled students, and Query 12 returns an empty result with this sample data. The query is included as required by the assignment.
- The assignment's Senior/Junior rule is evaluated using the current date when Query 16 runs.

## 📁 Project File

- `University_Course_Management_System.sql` — database, tables, sample records, and all 16 assignment queries.
- `README.md` — project description, relationship chart, workflow chart, and query details.

---

**Project:** Final Project – University Course Management System  
**Database:** MySQL
