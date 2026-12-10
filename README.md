# Hospital Data SQL Project

An end-to-end SQL project on hospital data using **PostgreSQL**. It covers table design with data-integrity constraints, 10 analytical queries, and an interactive dashboard that presents the results.

---

## Project Overview

Hospitals need to understand patient load, doctor availability, length of stay, and spending. This project answers those questions with SQL on a single table, `Hospital_data`, and visualizes the findings in a dashboard.

| Item | Details |
|---|---|
| Database | PostgreSQL |
| Dataset | 100 admission records, 10 hospitals, 10 cities, 10 departments (January to December 2023) |
| Queries | 10 analytical queries |
| Dashboard | HTML + Chart.js, with filters for hospital, city, and department |

---

## Database Schema

**Table: `Hospital_data`**

| Column | Data type | Description |
|---|---|---|
| `hospital_name` | VARCHAR(100), NOT NULL | Name of the hospital |
| `location` | VARCHAR(100) | City where the hospital is located |
| `department` | VARCHAR(100) | Medical department |
| `doctors_count` | INT, CHECK >= 0 | Number of doctors |
| `patients_count` | INT, CHECK >= 0 | Number of patients |
| `admission_date` | DATE | Date of admission |
| `discharge_date` | DATE | Date of discharge |
| `medical_expenses` | NUMERIC(12,2) | Medical expenses (₹) |

**Data integrity rules**
- Doctor and patient counts cannot be negative.
- `discharge_date` must be on or after `admission_date`, or it can be `NULL` (patient not yet discharged).

---

## Business Questions Answered

| # | Question | SQL concepts used |
|---|---|---|
| 1 | What is the total number of patients? | `SUM` |
| 2 | What is the average number of doctors per hospital? | `AVG` |
| 3 | Which 3 departments have the most patients? | `GROUP BY`, `ORDER BY`, `LIMIT` |
| 4 | Which hospital has the highest medical expenses? | `SUM`, `GROUP BY`, `LIMIT` |
| 5 | What is the average daily medical expense per hospital? | Date arithmetic, `NULLIF`, `ROUND` |
| 6 | Which record has the longest stay? | Date difference, `WHERE ... IS NOT NULL` |
| 7 | How many patients were treated in each city? | `SUM`, `GROUP BY` |
| 8 | What is the average length of stay per department? | `AVG`, date arithmetic |
| 9 | Which departments have the fewest patients? | `ORDER BY ... ASC`, `LIMIT` |
| 10 | What are the total medical expenses for each month? | `DATE_TRUNC`, `GROUP BY` |

### Sample query

```sql
-- Average daily medical expense per hospital
SELECT hospital_name,
       ROUND(SUM(medical_expenses) / NULLIF(SUM(discharge_date - admission_date), 0), 2) AS avg_expense_per_day
FROM Hospital_data
GROUP BY hospital_name
ORDER BY avg_expense_per_day DESC;
```

`NULLIF` prevents a division-by-zero error when the total stay is 0 days.

---

## Dashboard

`Hospital_operations_dashboard.html` turns the query results into an interactive view.

- **Filters:** hospital, city, and department, with a reset button
- **KPIs:** total medical expenses, patients treated, expense per patient, average length of stay, patients per doctor
- **Charts:** monthly expenses and patients, length-of-stay distribution, expenses by department, patients by city
- **Hospital comparison table:** ranked by total expenses
- **Key takeaways:** update automatically with the filters

The dashboard loads Chart.js from a CDN, so an internet connection is needed to display the charts.

---

## Repository Structure

```
hospital-data-sql-project/
├── Master SQL project on hospital data.sql   # table creation + 10 queries
├── Hospital_operations_dashboard.html        # interactive dashboard
└── README.md
```

---

## How to Run

**SQL**
1. Open pgAdmin or `psql` and connect to a PostgreSQL database.
2. Run the `CREATE TABLE` statement from the `.sql` file.
3. Load your data into `Hospital_data` (`INSERT` statements or the pgAdmin import tool).
4. Run the queries one by one and review the output.

**Dashboard**
- Download `Hospital_operations_dashboard.html` and open it in any browser, or
- View it online through GitHub Pages (Settings → Pages → deploy from the `main` branch).

---

## Skills Demonstrated

- Database design with `CHECK` and `NOT NULL` constraints
- Aggregate functions: `SUM`, `AVG`
- `GROUP BY`, `ORDER BY`, `LIMIT`
- Date calculations and `DATE_TRUNC` for monthly trends
- Safe calculations with `NULLIF` and `ROUND`
- Turning query results into a dashboard
