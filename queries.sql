USE hospital_750094003;

-- Q1: All doctors based at hospitals located in London
SELECT d.person_id AS doctor_id,
       d.name AS doctor_name,
       d.role AS role,
       h.name AS hospital_name,
       h.address
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.address LIKE '%London%'
ORDER BY d.name;

-- Q2: All prescriptions for a particular patient ordered by date (replace 'John Smith' with any patient name)
SELECT p.prescription_id,
       p.prescription_date,
       p.medication,
       d.name AS doctor_name
FROM prescriptions p
JOIN patients pt ON p.patient_id = pt.person_id
LEFT JOIN doctors d ON p.doctor_id = d.person_id
WHERE pt.name = 'John Smith'
ORDER BY p.prescription_date DESC;

-- Q3: All prescriptions given by a particular doctor (replace 'Dr. Michael Robinson' with the doctor's name)
SELECT p.prescription_id,
       p.prescription_date,
       pt.name AS patient_name,
       p.medication
FROM prescriptions p
JOIN doctors d ON p.doctor_id = d.person_id
JOIN patients pt ON p.patient_id = pt.person_id
WHERE d.name = 'Dr. Michael Robinson'
ORDER BY p.prescription_date DESC;

-- Q4: Add a new patient in London (uses an existing doctor_id = 15)
INSERT INTO patients (person_id, name, date_of_birth, address, role, doctor_id)
VALUES (1000, 'Sarah Taylor', '1990-05-15', '221B Baker Street, London', 'Patient', 15);
SELECT person_id, name, date_of_birth, address, role, doctor_id FROM patients WHERE person_id = 1000;


-- Q5: Doctor who has written the most prescriptions
SELECT d.person_id AS doctor_id,
       d.name AS doctor_name,
       COUNT(*) AS prescription_count
FROM prescriptions p
JOIN doctors d ON p.doctor_id = d.person_id
GROUP BY d.person_id, d.name
ORDER BY prescription_count DESC
LIMIT 1;

-- Q6: Doctors at the hospital with the largest size
SELECT d.person_id AS doctor_id,
       d.name AS doctor_name,
       h.name AS hospital_name,
       h.size
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.size = (SELECT MAX(size) FROM hospitals)
ORDER BY d.name;

