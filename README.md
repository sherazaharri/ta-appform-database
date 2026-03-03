# Teacher Assistant Application Management System (Oracle PL/SQL)

A fully normalized Oracle database system that manages student applications to courses, including skills, teaching experience, professor assignments, validation, auditing, bulk processing, and advanced reporting queries.

## 📌 Overview
This system models a university course application workflow where:
- Students apply to courses  
- Applications include skills and teaching experience  
- Professors are assigned to courses  
- Business rules are enforced via triggers  
- Modular PL/SQL packages handle core operations  

Designed using Oracle SQL and PL/SQL with strong relational integrity and 3NF normalization.

## 🗄️ Database Schema
### Core Tables
- `STUDENT`
- `COURSE`
- `APPLICATION`
- `SKILL`
- `TEACHING_EXPERIENCE`
- `PROFESSOR`

### Junction Tables
- `APPLICATION_SKILL`
- `APPLICATION_EXPERIENCE`
- `COURSE_PROFESSOR`

### Design Features
- Primary & Foreign Keys  
- Unique constraints (Email)  
- Many-to-Many relationship modeling  
- Fully normalized (3NF compliant)

## 📦 PL/SQL Packages
- **PKG_STUDENT_MANAGEMENT** – Student operations & status management  
- **PKG_APPLICATION_MANAGEMENT** – Application processing + bulk `FORALL` inserts  
- **PKG_PROFESSOR_COURSE_MANAGEMENT** – Professor-course assignments  
- **PKG_SKILL_EXPERIENCE_MANAGEMENT** – Skill & teaching experience management  

## ⚡ Advanced Features
- **Validation Triggers** – Enforce business rules and data integrity  
- **Audit Trigger** – Tracks student record updates  
- **Bulk Processing** – `FORALL` for performance optimization  
- **Multi-Table Queries (Q1–Q10)** – Complex joins, cursors, aggregations, reporting  

## 🛠️ Technologies
- Oracle SQL  
- PL/SQL  
- Packages  
- Triggers  
- Cursors  
- BULK COLLECT & FORALL  

## 📚 Concepts Demonstrated
- Advanced PL/SQL programming  
- Modular architecture  
- Trigger-based validation & auditing  
- Many-to-many modeling  
- Bulk performance optimization  
- Complex multi-table joins  
