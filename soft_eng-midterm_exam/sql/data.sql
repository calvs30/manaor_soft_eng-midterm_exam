CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    gender VARCHAR(50),
    contact_number VARCHAR(20),
    patient_address VARCHAR(225)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    department_id INT,
    full_name VARCHAR(100),
    specialization VARCHAR(100),
    contact_number VARCHAR(20)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20)
);

CREATE TABLE medical_records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    diagnosis TEXT,
    treatment TEXT,
    record_date DATE
);

CREATE TABLE billing (
    billing_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    billing_date DATE
);

INSERT INTO patients (patient_id, first_name, last_name, birth_date, gender, contact_number, patient_address)
VALUES 
(1, 'Juan', 'Dela Cruz', '1/30/1990', 'male', '09123456789', '123 Main St, Silang, Cavite'),
(2, 'Maria', 'Lopez', '11/22/1985', 'female', '09987654321', '456 Rizal St, Silang, Cavite'),
(3, 'Pedro', 'Poblete', '10/15/1980', 'male', '09987654344', '40 Rizal St, Silang, Cavite'),
(4, 'Joshua', 'Mendoza', '01/22/2001', 'male', '09987654440', '450 Rizal St, Silang, Cavite'),
(5, 'Ella', 'Anarna', '04/20/1995', 'female', '09987654328', '112 Kalubkob, Silang, Cavite'),
(6, 'Liam', 'Santos', '01/15/1992', 'male', '09123456789', '45 Mabini St, Dasmariñas, Cavite'),
(7, 'Sophia', 'Reyes', '03/22/1998', 'female', '09234567890', '78 Aguinaldo Hwy, Tagaytay, Cavite'),
(8, 'Noah', 'Garcia', '07/11/1994', 'male', '09345678901', '23 Mendez, Silang, Cavite'),
(9, 'Isabella', 'Lopez', '09/05/2000', 'female', '09456789012', '56 Poblacion, Carmona, Cavite'),
(10, 'Ethan', 'Delos Santos', '12/30/1996', 'male', '09567890123', '12 Molino Blvd, Bacoor, Cavite'),
(11, 'Mia', 'Velasco', '05/18/1997', 'female', '09678901234', '89 Molino 5, Bacoor, Cavite'),
(12, 'Alexander', 'Cruz', '02/27/1993', 'male', '09789012345', '34 Binakayan, Kawit, Cavite'),
(13, 'Emma', 'Torres', '11/14/1999', 'female', '09890123456', '67 Trece Martires, Cavite'),
(14, 'Lucas', 'Marquez', '06/09/1995', 'male', '09901234567', '101 Silang Crossing, Silang, Cavite'),
(15, 'Ava', 'Pascual', '08/21/2001', 'female', '09111222334', '88 City of Dasmariñas, Cavite'),
(16, 'Liam', 'Santos', '02/14/1995', 'male', '09122334455', '12 Aguinaldo Hwy, Tagaytay, Cavite'),
(17, 'Sophia', 'Reyes', '06/30/1998', 'female', '09233445566', '45 Mabini St, Dasmariñas, Cavite'),
(18, 'Noah', 'Garcia', '09/12/1994', 'male', '09344556677', '23 Mendez, Silang, Cavite'),
(19, 'Isabella', 'Lopez', '01/05/2000', 'female', '09455667788', '56 Poblacion, Carmona, Cavite'),
(20, 'Ethan', 'Delos Santos', '12/22/1996', 'male', '09566778899', '12 Molino Blvd, Bacoor, Cavite'),
(21, 'Mia', 'Velasco', '05/18/1997', 'female', '09677889900', '89 Molino 5, Bacoor, Cavite'),
(22, 'Alexander', 'Cruz', '02/27/1993', 'male', '09788990011', '34 Binakayan, Kawit, Cavite'),
(23, 'Emma', 'Torres', '11/14/1999', 'female', '09899001122', '67 Trece Martires, Cavite'),
(24, 'Lucas', 'Marquez', '06/09/1995', 'male', '09910112233', '101 Silang Crossing, Silang, Cavite'),
(25, 'Olivia', 'Pascual', '08/21/2001', 'female', '09121234567', '88 City of Dasmariñas, Cavite'),
(26, 'Benjamin', 'Santos', '03/03/1992', 'male', '09232345678', '15 Poblacion, Imus, Cavite'),
(27, 'Charlotte', 'Reyes', '07/17/1996', 'female', '09343456789', '72 Aguinaldo Hwy, Tagaytay, Cavite'),
(28, 'Henry', 'Garcia', '10/25/1994', 'male', '09454567890', '34 Mendez, Silang, Cavite'),
(29, 'Amelia', 'Lopez', '04/11/2000', 'female', '09565678901', '58 Poblacion, Carmona, Cavite'),
(30, 'James', 'Delos Santos', '09/08/1997', 'male', '09676789012', '22 Molino Blvd, Bacoor, Cavite');


INSERT INTO doctors (doctor_id, department_id, full_name, specialization, contact_number)
VALUES 
(1, 1, 'Dr. Migule Santos', 'Cardiology', '09081666731'),
(2, 2, 'Dr. Angela Reyes', 'Pediatrics', '09181234567'),
(3, 3, 'Dr. Robert Cruz', 'Neurology', '09282345678'),
(4, 4, 'Dr. Maria Lopez', 'Dermatology', '09383456789'),
(5, 1, 'Dr. Jonathan Torres', 'Cardiology', '09484567890'),
(6, 5, 'Dr. Patricia Garcia', 'Orthopedics', '09585678901'),
(7, 2, 'Dr. Kevin Velasco', 'Pediatrics', '09686789012'),
(8, 3, 'Dr. Stephanie Marquez', 'Neurology', '09787890123'),
(9, 4, 'Dr. Daniel Pascual', 'Dermatology', '09888901234'),
(10, 5, 'Dr. Michelle Santos', 'Orthopedics', '09989012345');


INSERT INTO departments (department_id, department_name, location)
VALUES
(1, 'Cardiology', '2nd Floor'),
(2, 'Pediatrics', '1st Floor'),
(3, 'Neurology', '3rd Floor'),
(4, 'Dermatology', '4th Floor'),
(5, 'Orthopedics', '5th Floor'),
(6, 'Radiology', '6th Floor'),
(7, 'Oncology', '7th Floor'),
(8, 'Gynecology', '1st Floor'),
(9, 'ENT', '2nd Floor'),
(10, 'Emergency', 'Ground Floor');


INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status)
VALUES 
(1, 1, 1, '2026-04-10 10:00:00', 'Completed'),
(2, 2, 2, '2026-04-11 14:00:00', 'Scheduled'),
(3, 3, 3, '2026-04-12 09:00:00', 'Scheduled'),
(4, 4, 4, '2026-04-12 11:30:00', 'Completed'),
(5, 5, 5, '2026-04-13 08:30:00', 'Cancelled'),
(6, 6, 1, '2026-04-13 13:00:00', 'Scheduled'),
(7, 7, 2, '2026-04-14 10:30:00', 'Completed'),
(8, 8, 3, '2026-04-14 15:00:00', 'Scheduled'),
(9, 9, 4, '2026-04-15 09:15:00', 'Completed'),
(10, 10, 5, '2026-04-15 14:30:00', 'Scheduled'),
(11, 11, 1, '2026-04-16 08:00:00', 'Completed'),
(12, 12, 2, '2026-04-16 12:30:00', 'Cancelled'),
(13, 13, 3, '2026-04-17 10:00:00', 'Scheduled'),
(14, 14, 4, '2026-04-17 13:45:00', 'Completed'),
(15, 15, 5, '2026-04-18 09:30:00', 'Scheduled'),
(16, 1, 1, '2026-04-18 14:15:00', 'Completed'),
(17, 2, 2, '2026-04-19 10:00:00', 'Scheduled'),
(18, 3, 3, '2026-04-19 11:30:00', 'Completed'),
(19, 4, 4, '2026-04-20 08:45:00', 'Scheduled'),
(20, 5, 5, '2026-04-20 13:00:00', 'Completed'),
(21, 6, 1, '2026-04-21 09:00:00', 'Scheduled'),
(22, 7, 2, '2026-04-21 14:30:00', 'Completed'),
(23, 8, 3, '2026-04-22 10:15:00', 'Scheduled'),
(24, 9, 4, '2026-04-22 12:45:00', 'Completed'),
(25, 10, 5, '2026-04-23 08:30:00', 'Scheduled'),
(26, 11, 1, '2026-04-23 11:00:00', 'Completed'),
(27, 12, 2, '2026-04-24 09:45:00', 'Scheduled'),
(28, 13, 3, '2026-04-24 13:15:00', 'Completed'),
(29, 14, 4, '2026-04-25 10:30:00', 'Scheduled'),
(30, 15, 5, '2026-04-25 14:00:00', 'Completed');


INSERT INTO medical_records (record_id, patient_id, diagnosis, treatment, record_date)
VALUES
(1, 1, 'Hypertension', 'Prescribed medication', '2026-04-10'),
(2, 2, 'Routine Check-up', 'No treatment needed', '2026-04-11'),
(3, 3, 'Migraine', 'Prescribed pain relievers', '2026-04-12'),
(4, 4, 'Acne', 'Topical cream prescribed', '2026-04-12'),
(5, 5, 'Fractured Arm', 'Cast applied', '2026-04-13'),
(6, 6, 'Hypertension', 'Adjusted medication', '2026-04-13'),
(7, 7, 'Flu', 'Prescribed antiviral', '2026-04-14'),
(8, 8, 'Migraine', 'Pain management therapy', '2026-04-14'),
(9, 9, 'Eczema', 'Topical ointment applied', '2026-04-15'),
(10, 10, 'Knee Pain', 'Physical therapy recommended', '2026-04-15'),
(11, 11, 'High Blood Pressure', 'Medication adjusted', '2026-04-16'),
(12, 12, 'Routine Check-up', 'No treatment needed', '2026-04-16'),
(13, 13, 'Migraine', 'Prescribed medication', '2026-04-17'),
(14, 14, 'Acne', 'Topical cream prescribed', '2026-04-17'),
(15, 15, 'Sprained Ankle', 'Rest and ice therapy', '2026-04-18'),
(16, 1, 'Hypertension', 'Medication review', '2026-04-18'),
(17, 2, 'Flu', 'Prescribed medication', '2026-04-19'),
(18, 3, 'Migraine', 'Adjusted medication', '2026-04-19'),
(19, 4, 'Skin Rash', 'Antihistamine prescribed', '2026-04-20'),
(20, 5, 'Knee Pain', 'Physical therapy follow-up', '2026-04-20'),
(21, 6, 'Fractured Arm', 'Follow-up cast check', '2026-04-21'),
(22, 7, 'Routine Check-up', 'No treatment needed', '2026-04-21'),
(23, 8, 'Migraine', 'Pain management therapy', '2026-04-22'),
(24, 9, 'Eczema', 'Ointment review', '2026-04-22'),
(25, 10, 'Knee Pain', 'Physical therapy session', '2026-04-23'),
(26, 11, 'Hypertension', 'Medication review', '2026-04-23'),
(27, 12, 'Flu', 'Prescribed antiviral', '2026-04-24'),
(28, 13, 'Migraine', 'Medication adjustment', '2026-04-24'),
(29, 14, 'Acne', 'Topical cream prescribed', '2026-04-25'),
(30, 15, 'Sprained Ankle', 'Rest and ice therapy', '2026-04-25');


INSERT INTO billing (billing_id, patient_id, total_amount, payment_status, billing_date)
VALUES
(1, 1, 1500.00, 'Paid', '2026-04-10'),
(2, 2, 1200.00, 'Unpaid', '2026-04-11'),
(3, 3, 1800.00, 'Paid', '2026-04-12'),
(4, 4, 900.00, 'Unpaid', '2026-04-12'),
(5, 5, 2500.00, 'Paid', '2026-04-13'),
(6, 6, 1500.00, 'Unpaid', '2026-04-13'),
(7, 7, 1100.00, 'Paid', '2026-04-14'),
(8, 8, 1800.00, 'Unpaid', '2026-04-14'),
(9, 9, 1200.00, 'Paid', '2026-04-15'),
(10, 10, 2000.00, 'Unpaid', '2026-04-15'),
(11, 11, 1600.00, 'Paid', '2026-04-16'),
(12, 12, 1400.00, 'Unpaid', '2026-04-16'),
(13, 13, 1700.00, 'Paid', '2026-04-17'),
(14, 14, 1300.00, 'Unpaid', '2026-04-17'),
(15, 15, 2100.00, 'Paid', '2026-04-18'),
(16, 1, 1500.00, 'Paid', '2026-04-18'),
(17, 2, 1200.00, 'Unpaid', '2026-04-19'),
(18, 3, 1800.00, 'Paid', '2026-04-19'),
(19, 4, 900.00, 'Unpaid', '2026-04-20'),
(20, 5, 2500.00, 'Paid', '2026-04-20'),
(21, 6, 1500.00, 'Unpaid', '2026-04-21'),
(22, 7, 1100.00, 'Paid', '2026-04-21'),
(23, 8, 1800.00, 'Unpaid', '2026-04-22'),
(24, 9, 1200.00, 'Paid', '2026-04-22'),
(25, 10, 2000.00, 'Unpaid', '2026-04-23'),
(26, 11, 1600.00, 'Paid', '2026-04-23'),
(27, 12, 1400.00, 'Unpaid', '2026-04-24'),
(28, 13, 1700.00, 'Paid', '2026-04-24'),
(29, 14, 1300.00, 'Unpaid', '2026-04-25'),
(30, 15, 2100.00, 'Paid', '2026-04-25');