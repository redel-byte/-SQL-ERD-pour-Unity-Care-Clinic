# Unity Care Clinic — Hospital Management Database

### **Database Design & SQL Operations Project**

---

## **Project Overview**

This project consists of designing and implementing a **complete hospital management database** for **Unity Care Clinic**.
The objective is to build a **robust, scalable, and secure** database system capable of supporting all of the clinic’s operational needs, including:

* Management of **departments** and **medical/administrative staff**
* Records of **patients**
* **Admissions** and **room assignments**
* **Appointments** planning
* Management of **medications** and **prescriptions**

The project includes designing the database schema, implementing SQL scripts, completing 20 core SQL exercises, 5 advanced JOIN challenges, and documenting all work.

---

## **Objectives**

### **Main Objective**

Create a well-structured, efficient relational database that ensures optimal data organization, performance, and security.

### **Technical Objectives**

* Build the database schema based on the provided ERD.
* Write optimized SQL scripts for creating tables, constraints, and indexes.
* Complete SQL exercises covering CRUD, filtering, aggregation, grouping, and joins.
* Create a SQL view and implement advanced join queries.
* Ensure data integrity via constraints and relational modeling.

---

##  **Database Structure**

The database manages the following components:

* **Departments**
* **Doctors & Staff**
* **Patients**
* **Rooms & Admissions**
* **Appointments**
* **Medicines**
* **Prescriptions**

A full **Entity–Relationship Diagram (ERD)** is included in this repository.

---

##  **SQL Exercises Included**

###  **CRUD Operations**

1. Insert a new patient ("Alex Johnson", 15 July 1990, Male, phone 1234567890).

###  **Basic SELECT Queries**

2. Retrieve all departments with their locations.
3. List patients ordered by birthdate (ascending).
4. Retrieve patient genders without duplicates (DISTINCT).
5. Get the first 3 doctors (LIMIT).
6. Get patients born after the year 2000.

###  **Operators**

7. Retrieve doctors from "Cardiology" OR "Neurology".
8. List admissions between 1 Dec and 7 Dec 2024.

###  **Conditional Expressions**

9. Categorize patients into **Child / Adult / Senior** based on age.

###  **Aggregate Functions**

10. Count total appointments.
11. Count doctors per department (GROUP BY).
12. Calculate the average age of patients.
13. Get the most recent appointment.
14. Sum admissions per room.

###  **Constraints & Filtering**

15. Retrieve patients without an email.

###  **Joins**

16. Retrieve appointments with doctor and patient names.

###  **Data Modification**

17. Delete appointments before 2024.
18. Update department name "Oncology" → "Cancer Treatment".

###  **Grouping**

19. List genders with at least 2 patients (HAVING).

###  **Views**

20. Create a view for active admissions.

---

##  **Bonus: Advanced JOIN Challenges**

1. Patients and their treating doctors using admissions + patients + doctors.
2. List appointments with the corresponding department.
3. Medicines prescribed by each doctor.
4. Admissions with their assigned rooms.
5. Patient statistics per department.

---

##  **Performance Optimization**

* Indexes applied on frequently queried fields:

  * doctor_id
  * patient_id
  * department_id
* Avoid unnecessary data duplication.
* Use optimized SELECT queries with proper filtering.

---

##  **Security & Data Integrity**

* Use of constraints:

  * `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`
* Sensitive data protection (e.g., emails).
* Role-based database access recommended.

---

##  **Deliverables**

Your GitHub repository includes:

* `README.md` (this file)
* `schema.sql` — all table definitions + constraints
* `data.sql` — test/insertion data
* `exercises.sql` — all solutions to the 20 exercises
* `bonus_joins.sql` — all advanced JOIN queries
* `ERD.png` / `ERD.pdf` — database diagram

---

##  **Timeline**

* **Start Date:** 01/12/2025 — 10:00
* **Submission Deadline:** 03/12/2025 — before 17:00

---

##  Author

Project completed as part of the SQL & Database Architecture module.


