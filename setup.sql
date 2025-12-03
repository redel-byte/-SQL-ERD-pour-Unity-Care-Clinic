CREATE DATABASE Hospital_Database;
USE Hospital_Database;

CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender ENUM ('Male','Female','chleh') DEFAULT 'chleh',
    date_of_birth DATE,
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(10),
    room_type ENUM('General','Private','ICU'),
    availability TINYINT
);

CREATE TABLE departments(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50),
    location VARCHAR(100)
);

CREATE TABLE staff(
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    job_title VARCHAR(50),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE doctors(
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialization VARCHAR(50),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE admissions(
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    admission_date DATE,
    discharge_date DATE,
    patient_id INT,
    room_id INT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_date DATE,
    appointment_time TIME,
    reason VARCHAR(255),
    doctor_id INT,
    patient_id INT,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

CREATE TABLE medications(
    medication_id INT PRIMARY KEY AUTO_INCREMENT,
    medication_name VARCHAR(100),
    dosage VARCHAR(50)
);

CREATE TABLE prescriptions(
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    prescription_date DATE,
    dosage_instructions VARCHAR(255),
    patient_id INT,
    doctor_id INT,
    medication_id INT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (medication_id) REFERENCES medications(medication_id)
);



---------- fake data ----------


-- Insert fake data into patient table
INSERT INTO patient (first_name, last_name, gender, date_of_birth, phone_number, email, address) VALUES
('John', 'Smith', 'Male', '1985-03-15', '555-0101', 'john.smith@email.com', '123 Main St, Springfield'),
('Sarah', 'Johnson', 'Female', '1990-07-22', '555-0102', 'sarah.j@email.com', '456 Oak Ave, Springfield'),
('Michael', 'Williams', 'Male', '1978-11-30', '555-0103', 'mike.w@email.com', '789 Pine Rd, Springfield'),
('Emily', 'Brown', 'Female', '1995-02-14', '555-0104', 'emily.b@email.com', '321 Elm St, Springfield'),
('David', 'Miller', 'Male', '1982-09-08', '555-0105', 'david.m@email.com', '654 Birch Ln, Springfield'),
('Jennifer', 'Davis', 'Female', '1975-05-19', '555-0106', 'jen.d@email.com', '987 Cedar Dr, Springfield'),
('Robert', 'Garcia', 'Male', '1988-12-25', '555-0107', 'rob.g@email.com', '147 Maple St, Springfield'),
('Lisa', 'Martinez', 'Female', '1992-04-03', '555-0108', 'lisa.m@email.com', '258 Walnut Ave, Springfield'),
('James', 'Wilson', 'Male', '1965-08-17', '555-0109', 'james.w@email.com', '369 Spruce Ct, Springfield'),
('Maria', 'Taylor', 'Female', '1980-01-28', '555-0110', 'maria.t@email.com', '741 Ash Blvd, Springfield'),
('Thomas', 'Anderson', 'chleh', '1998-06-12', '555-0111', 'thomas.a@email.com', '852 Poplar Way, Springfield'),
('Jessica', 'Thompson', 'Female', '1993-10-05', '555-0112', 'jessica.t@email.com', '963 Willow Rd, Springfield'),
('Christopher', 'Lee', 'Male', '1987-03-21', '555-0113', 'chris.l@email.com', '159 Sycamore Ln, Springfield'),
('Amanda', 'Walker', 'Female', '1972-07-09', '555-0114', 'amanda.w@email.com', '753 Redwood Dr, Springfield'),
('Daniel', 'Harris', 'Male', '1991-11-16', '555-0115', 'daniel.h@email.com', '357 Fir St, Springfield'),
('Alex', 'Johnson', 'Male', '1990-07-15', '1234567890');

-- Insert fake data into departments
INSERT INTO departments (department_name, location) VALUES
('Cardiology', 'First Floor, Wing A'),
('Neurology', 'Second Floor, Wing B'),
('Pediatrics', 'First Floor, Wing C'),
('Orthopedics', 'Second Floor, Wing A'),
('Emergency', 'Ground Floor, Main Building'),
('Oncology', 'Third Floor, Wing A'),
('Radiology', 'Basement, Imaging Center'),
('General Surgery', 'Third Floor, Wing B'),
('Intensive Care Unit', 'Second Floor, Special Wing'),
('Laboratory', 'First Floor, Near Emergency');

-- Insert fake data into rooms
INSERT INTO rooms (room_number, room_type, availability) VALUES
('101', 'General', 1),
('102', 'General', 1),
('103', 'General', 0),
('104', 'General', 1),
('105', 'General', 1),
('201', 'Private', 1),
('202', 'Private', 0),
('203', 'Private', 1),
('204', 'Private', 1),
('301', 'ICU', 1),
('302', 'ICU', 0),
('303', 'ICU', 1),
('401', 'General', 1),
('402', 'General', 1),
('501', 'Private', 1);

-- Insert fake data into staff
INSERT INTO staff (first_name, last_name, job_title, phone_number, email, department_id) VALUES
('Susan', 'Clark', 'Nurse', '555-0201', 'susan.c@hospital.com', 1),
('Mark', 'Lewis', 'Lab Technician', '555-0202', 'mark.l@hospital.com', 10),
('Karen', 'Robinson', 'Administrator', '555-0203', 'karen.r@hospital.com', 5),
('Steven', 'Young', 'Radiology Technician', '555-0204', 'steven.y@hospital.com', 7),
('Nancy', 'King', 'Head Nurse', '555-0205', 'nancy.k@hospital.com', 9),
('Paul', 'Wright', 'Receptionist', '555-0206', 'paul.w@hospital.com', 5),
('Sandra', 'Scott', 'Nurse', '555-0207', 'sandra.s@hospital.com', 3),
('Kevin', 'Green', 'Lab Manager', '555-0208', 'kevin.g@hospital.com', 10),
('Donna', 'Adams', 'Nurse', '555-0209', 'donna.a@hospital.com', 1),
('Gregory', 'Baker', 'IT Support', '555-0210', 'greg.b@hospital.com', 5);

-- Insert fake data into doctors
INSERT INTO doctors (first_name, last_name, specialization, phone_number, email, department_id) VALUES
('Richard', 'Moore', 'Cardiologist', '555-0301', 'richard.m@hospital.com', 1),
('Patricia', 'Allen', 'Neurologist', '555-0302', 'patricia.a@hospital.com', 2),
('Charles', 'Hall', 'Pediatrician', '555-0303', 'charles.h@hospital.com', 3),
('Linda', 'White', 'Orthopedic Surgeon', '555-0304', 'linda.w@hospital.com', 4),
('Edward', 'Harris', 'Emergency Physician', '555-0305', 'edward.h@hospital.com', 5),
('Barbara', 'Martin', 'Oncologist', '555-0306', 'barbara.m@hospital.com', 6),
('George', 'Thompson', 'Radiologist', '555-0307', 'george.t@hospital.com', 7),
('Margaret', 'Garcia', 'General Surgeon', '555-0308', 'margaret.g@hospital.com', 8),
('Joseph', 'Martinez', 'Intensivist', '555-0309', 'joseph.m@hospital.com', 9),
('Dorothy', 'Robinson', 'Cardiologist', '555-0310', 'dorothy.r@hospital.com', 1);

-- Insert fake data into admissions
INSERT INTO admissions (admission_date, discharge_date, patient_id, room_id) VALUES
('2024-01-15', '2024-01-20', 1, 3),
('2024-01-16', '2024-01-22', 2, 8),
('2024-01-18', '2024-01-25', 3, 12),
('2024-01-20', NULL, 4, 6),
('2024-01-22', '2024-01-28', 5, 1),
('2024-01-23', NULL, 6, 11),
('2024-01-25', '2024-01-30', 7, 4),
('2024-01-26', NULL, 8, 9),
('2024-01-28', '2024-02-02', 9, 2),
('2024-01-30', NULL, 10, 13);

-- Insert fake data into appointments
INSERT INTO appointments (appointment_date, appointment_time, reason, doctor_id, patient_id) VALUES
('2024-02-01', '09:00:00', 'Routine checkup', 1, 1),
('2024-02-01', '10:30:00', 'Headache consultation', 2, 2),
('2024-02-01', '14:00:00', 'Child vaccination', 3, 3),
('2024-02-02', '11:00:00', 'Knee pain evaluation', 4, 4),
('2024-02-02', '15:30:00', 'Chest pain follow-up', 5, 5),
('2024-02-03', '08:45:00', 'Cancer screening', 6, 6),
('2024-02-03', '13:15:00', 'MRI scan consultation', 7, 7),
('2024-02-04', '10:00:00', 'Pre-surgery consultation', 8, 8),
('2024-02-04', '16:00:00', 'ICU follow-up', 9, 9),
('2024-02-05', '09:30:00', 'Cardiology consultation', 10, 10),
('2024-02-05', '14:45:00', 'Heart palpitations', 1, 11),
('2024-02-06', '11:30:00', 'Migraine treatment', 2, 12),
('2024-02-06', '15:00:00', 'Pediatric asthma', 3, 13),
('2024-02-07', '10:15:00', 'Fracture follow-up', 4, 14),
('2024-02-07', '16:30:00', 'Emergency follow-up', 5, 15);

-- Insert fake data into medications
INSERT INTO medications (medication_name, dosage) VALUES
('Amoxicillin', '500mg'),
('Ibuprofen', '400mg'),
('Lisinopril', '10mg'),
('Metformin', '850mg'),
('Atorvastatin', '20mg'),
('Levothyroxine', '50mcg'),
('Albuterol', '100mcg inhaler'),
('Omeprazole', '40mg'),
('Hydrochlorothiazide', '25mg'),
('Sertraline', '50mg'),
('Warfarin', '5mg'),
('Insulin Glargine', '100 units/mL'),
('Prednisone', '20mg'),
('Gabapentin', '300mg'),
('Tramadol', '50mg');

-- Insert fake data into prescriptions
INSERT INTO prescriptions (prescription_date, dosage_instructions, patient_id, doctor_id, medication_id) VALUES
('2024-01-16', 'Take one tablet twice daily for 7 days', 1, 1, 1),
('2024-01-17', 'Take 400mg every 6 hours as needed for pain', 2, 2, 2),
('2024-01-18', 'Take one tablet daily in the morning', 3, 3, 3),
('2024-01-19', 'Take 850mg twice daily with meals', 4, 4, 4),
('2024-01-20', 'Take one tablet at bedtime', 5, 5, 5),
('2024-01-21', 'Take 50mcg daily on empty stomach', 6, 6, 6),
('2024-01-22', 'Use 1-2 puffs every 4-6 hours as needed', 7, 7, 7),
('2024-01-23', 'Take one capsule daily before breakfast', 8, 8, 8),
('2024-01-24', 'Take one tablet daily in the morning', 9, 9, 9),
('2024-01-25', 'Take 50mg once daily', 10, 10, 10),
('2024-01-26', 'Take as directed by physician', 11, 1, 11),
('2024-01-27', 'Inject 10 units subcutaneously at bedtime', 12, 2, 12),
('2024-01-28', 'Take 20mg daily for 5 days', 13, 3, 13),
('2024-01-29', 'Take 300mg three times daily', 14, 4, 14),
('2024-01-30', 'Take 50mg every 6 hours as needed for pain', 15, 5, 15);