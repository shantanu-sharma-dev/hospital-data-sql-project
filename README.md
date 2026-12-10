# Hospital Data SQL Project

A PostgreSQL project that analyzes hospital data, including patient counts, doctors, department load, length of stay, and medical expenses.

## Database Schema

**Table: `Hospital_data`**

| Column | Type | Description |
|---|---|---|
| hospital_name | VARCHAR(100) | Name of the hospital |
| location | VARCHAR(100) | City of the hospital |
| department | VARCHAR(100) | Department name |
| doctors_count | INT | Number of doctors (must be >= 0) |
| patients_count | INT | Number of patients (must be >= 0) |
| admission_date | DATE | Admission date |
| discharge_date | DATE | Discharge date (must not be before admission) |
| medical_expenses | NUMERIC(12,2) | Medical expenses |

## Business Questions Answered

1. Total number of patients
2. Average number of doctors per hospital
3. Top 3 departments with the most patients
4. Hospital with the highest medical expenses
5. Average daily medical expense per hospital
6. Record with the longest stay
7. Total patients treated in each city
8. Average stay (in days) per department
9. Departments with the fewest patients
10. Monthly total medical expenses

## Sample Query

```sql
-- Top 3 departments with the highest number of patients
SELECT department, SUM(patients_count) AS total_patients
FROM Hospital_data
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;
```

## Files

- `Master SQL project on hospital data.sql`: table creation and all analysis queries

## How to Run

1. Open pgAdmin or `psql` and connect to your PostgreSQL database.
2. Run the `CREATE TABLE` statement.
3. Insert your sample data.
4. Run the queries one by one.

## Skills Demonstrated

Aggregate functions (SUM, AVG), GROUP BY, ORDER BY and LIMIT, date arithmetic, `DATE_TRUNC`, `NULLIF`, `ROUND`, and constraints (`CHECK`, `NOT NULL`).
