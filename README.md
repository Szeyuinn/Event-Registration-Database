# Oracle Backend Database Portfolio

This repository demonstrates my backend database development skills using
**Oracle SQL and PL/SQL**, focusing on data modeling, business logic enforcement,
and data consistency through **functions and triggers**.

The project is independently implemented for portfolio and interview purposes
and does **not** contain any university-owned source code.

---

## 📌 Project Overview

The system models a simple activity participation workflow where:
- People can participate in activities
- Each participation has a start and end time
- The system automatically calculates elapsed time
- Completed activities are counted per person

This mirrors real-world backend logic commonly used in
**enterprise systems**, **event tracking**, and **transactional applications**.

---

## 🛠️ Technologies Used

- Oracle Database
- SQL (DDL, DML)
- PL/SQL
- Oracle Functions
- Oracle Triggers
- Referential Integrity & Constraints

---

## 📂 Project Structure

├── schema.sql # Database tables and relationships

├── functions.sql # Business logic functions

├── triggers.sql # Automatic data consistency triggers

├── queries.sql # Data updates and reports

└── README.md


---

## 🗄️ Database Schema

### Tables

#### `person`
Stores basic participant information.

- `person_id` (Primary Key)
- `first_name`
- `last_name`
- `completed_count` (derived value)

#### `activity`
Defines available activities.

- `activity_id` (Primary Key)
- `activity_name`

#### `participation`
Tracks participation details.

- `participation_id` (Primary Key)
- `person_id` (Foreign Key)
- `activity_id` (Foreign Key)
- `start_time`
- `end_time`
- `elapsed_time` (auto-calculated)

---

## ⚙️ Core Backend Logic

### 1️⃣ Duration Calculation Function

A PL/SQL function calculates elapsed time while:
- Handling NULL values safely
- Validating business rules
- Raising meaningful errors

```sql
calc_elapsed_time(start_time, end_time)
```

#### Key concepts demonstrated:
- Defensive programming
- Exception handling
- Date & interval arithmetic


### 2️⃣ Trigger-Driven Automation

A BEFORE INSERT OR UPDATE trigger ensures:
- Duration is always calculated automatically
- Data remains consistent regardless of source (UI, API, batch job)
```sql
BEFORE INSERT OR UPDATE ON participation
```

#### Why this matters:
- Prevents duplicated logic in application code
- Ensures data correctness at the database level


### 3️⃣ Aggregated Update Logic

A batch update recalculates completed activity counts per person based on:
- Finished participations only
- Accurate relational data

#### This demonstrates:
- Correlated subqueries
- Aggregate functions
- Data integrity maintenance

---

## 👤 Author
Sze Yuin Tan

