-- Q1: All doctors at a particular hospital in London (example: St. Mary's Hospital)
SELECT d.doctor_id, d.name AS doctor_name, d.specialty, h.name AS hospital_name
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.name = "St. Mary's Hospital London"
ORDER BY doctor_name;

-- Q2: All prescriptions for a particular patient in London (example: Emily Brown)
SELECT pr.prescription_id, pr.prescription_date, pr.medication, d.name AS doctor_name
FROM prescriptions pr
JOIN patients pt ON pr.patient_id = pt.patient_id
JOIN doctors d ON pr.doctor_id = d.doctor_id
WHERE pt.name = "Emily Brown"
ORDER BY pr.prescription_date DESC;

-- Q3: All prescriptions given by a particular doctor in London (example: Dr. Olivia Smith)
SELECT pr.prescription_id, pr.prescription_date, pt.name AS patient_name, pr.medication
FROM prescriptions pr
JOIN doctors d ON pr.doctor_id = d.doctor_id
JOIN patients pt ON pr.patient_id = pt.patient_id
WHERE d.name = "Olivia Smith"
ORDER BY pr.prescription_date DESC;

-- Q4: Add a new patient in London
INSERT INTO patients ( name, dob, doctor_id, address)
VALUES ("Sarah Taylor", "1990-05-15", 1, "221B Baker Street, London");
SELECT LAST_INSERT_ID() AS new_patient_id;

-- Q5: Doctor with the most prescriptions in London
SELECT d.doctor_id, d.name AS doctor_name, COUNT(pr.prescription_id) AS prescription_count
FROM prescriptions pr
JOIN doctors d ON pr.doctor_id = d.doctor_id
GROUP BY d.doctor_id
ORDER BY prescription_count DESC
LIMIT 1;

-- Q6: Doctors at the hospital with the biggest size
SELECT d.doctor_id, d.name AS doctor_name, h.name AS hospital_name, h.size
FROM doctors d
JOIN hospitals h ON d.hospital_id = h.hospital_id
WHERE h.size = (SELECT MAX(size) FROM hospitals)
ORDER BY doctor_name
