CREATE TABLE Hospital_data (
    hospital_name    VARCHAR(100) NOT NULL,
    location         VARCHAR(100),
    department       VARCHAR(100),
    doctors_count    INT CHECK (doctors_count >= 0),
    patients_count   INT CHECK (patients_count >= 0),
    admission_date   DATE,
    discharge_date   DATE,
    medical_expenses NUMERIC(12,2),
    CHECK (discharge_date IS NULL OR discharge_date >= admission_date)
);

Select * From Hospital_data;

--1. Total Number of Patients
SELECT SUM(patients_count) AS total_patients
FROM Hospital_data;

--2. Average Number of Doctors per Hospital
SELECT AVG(doctors_count) AS avg_doctors_per_hospital
FROM Hospital_data;

--3. Top 3 Departments with the Highest Number of Patients
SELECT department, SUM(patients_count) AS total_patients
FROM Hospital_data
GROUP BY department
ORDER BY total_patients DESC
LIMIT 3;

--4. Hospital with the Maximum Medical Expenses
SELECT hospital_name, SUM(medical_expenses) AS total_expenses
FROM Hospital_data
GROUP BY hospital_name
ORDER BY total_expenses DESC
LIMIT 1;

--5. Daily Average Medical Expenses
SELECT hospital_name,
       ROUND(SUM(medical_expenses) / NULLIF(SUM(discharge_date - admission_date), 0), 2) AS avg_expense_per_day
FROM Hospital_data
GROUP BY hospital_name
ORDER BY avg_expense_per_day DESC;

--6. Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.
SELECT hospital_name,
       department,
       admission_date,
       discharge_date,
       (discharge_date - admission_date) AS stay_days
FROM Hospital_data
WHERE discharge_date IS NOT NULL
ORDER BY stay_days DESC
LIMIT 1;

--7. Count the total number of patients treated in each city. 
SELECT location AS city,
       SUM(patients_count) AS total_patients
FROM Hospital_data
GROUP BY location
ORDER BY total_patients DESC;

--8. Calculate the average number of days patients spend in each department. 
SELECT department,
       ROUND(AVG(discharge_date - admission_date), 2) AS avg_stay_days
FROM Hospital_data
WHERE discharge_date IS NOT NULL
GROUP BY department
ORDER BY avg_stay_days DESC;

--9. Find the department with the least number of patients. 
SELECT department, SUM(patients_count) AS total_patients
FROM Hospital_data
GROUP BY department
ORDER BY total_patients ASC
LIMIT 3;

--10. Group the data by month and calculate the total medical expenses for each month. 
SELECT DATE_TRUNC('month', admission_date)::DATE AS month,
       SUM(medical_expenses) AS total_expenses
FROM Hospital_data
GROUP BY DATE_TRUNC('month', admission_date)
ORDER BY month;
