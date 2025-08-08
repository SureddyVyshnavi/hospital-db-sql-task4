-- 1. Count total number of patients
SELECT COUNT(*) AS total_patients FROM Patients;

-- 2. Count patients by gender
SELECT gender, COUNT(*) AS count_by_gender
FROM Patients
GROUP BY gender;

-- 3. Average age of all patients
SELECT AVG(age) AS average_age FROM Patients;

-- 4. Total number of doctors by department
SELECT dept_id, COUNT(*) AS total_doctors
FROM Doctors
GROUP BY dept_id;

-- 5. Count appointments per doctor
SELECT doct_id, COUNT(*) AS appointments_count
FROM Appointments
GROUP BY doct_id;

-- 6. Count appointments per patient (who had more than 1)
SELECT patient_id, COUNT(*) AS total_appointments
FROM Appointments
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- 7. Minimum and Maximum age among patients
SELECT MIN(age) AS min_age, MAX(age) AS max_age FROM Patients;

-- 8. Average age by gender
SELECT gender, ROUND(AVG(age), 2) AS avg_age
FROM Patients
GROUP BY gender;

-- 9. Count of distinct specializations
SELECT COUNT(DISTINCT specialization) AS total_specializations
FROM Doctors;

-- 10. Count medical records per patient
SELECT patient_id, COUNT(*) AS records_count
FROM MedicalRecords
GROUP BY patient_id;
