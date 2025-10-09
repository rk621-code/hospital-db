-- load_data.sql
USE hospital_db;
SET FOREIGN_KEY_CHECKS=0;

LOAD DATA LOCAL INFILE 'data/hospitals.csv'
INTO TABLE hospitals
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 LINES
(name, address, size, type, accreditation_status);

LOAD DATA LOCAL INFILE 'data/doctors.csv'
INTO TABLE doctors
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 LINES
(name, specialty, hospital_id);

LOAD DATA LOCAL INFILE 'data/patients.csv'
INTO TABLE patients
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 LINES
(name, dob, gender, doctor_id, address);

LOAD DATA LOCAL INFILE 'data/prescriptions.csv'
INTO TABLE prescriptions
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 LINES
(patient_id, doctor_id, prescription_date, medication, dosage, notes);

SET FOREIGN_KEY_CHECKS=1;
