-- create_tables.sql
DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hospital_db;

CREATE TABLE hospitals (
  hospital_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  address VARCHAR(255),
  size INT,
  type VARCHAR(100),
  accreditation_status VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  specialty VARCHAR(100),
  hospital_id INT,
  FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  dob DATE,
  gender VARCHAR(10),
  doctor_id INT,
  address VARCHAR(255),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE prescriptions (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT,
  prescription_date DATE,
  medication VARCHAR(255),
  dosage VARCHAR(100),
  notes TEXT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE INDEX idx_doctor_hospital ON doctors(hospital_id);
CREATE INDEX idx_patient_doctor ON patients(doctor_id);
CREATE INDEX idx_presc_date ON prescriptions(prescription_date);
