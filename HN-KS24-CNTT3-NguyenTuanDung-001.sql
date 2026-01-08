CREATE DATABASE Hackathon;
USE Hackathon;

CREATE TABLE Patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM ('Male', 'Female', 'Other'),
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE Doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    years_of_experience INT CHECK (years_of_experience >= 0),
    consultation_fee DECIMAL(10,2) NOT NULL CHECK (consultation_fee >= 0)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id VARCHAR(10),
    doctor_id VARCHAR(10),
    appointment_date TIMESTAMP NOT NULL,
    status ENUM ('Scheduled', 'Completed', 'Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT UNIQUE,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

INSERT INTO Patients VALUES
('P001','Nguyen Van An','1995-03-15','Male','0912345678','Hanoi, Vietnam'),
('P002','Tran Thi Binh','1998-07-22','Female','0923456789','Ho Chi Minh, Vietnam'),
('P003','Le Minh Chau','2000-12-05','Other','0934567890','Da Nang, Vietnam'),
('P004','Pham Hoang Duc','1987-09-10','Male','0945678901','Can Tho, Vietnam'),
('P005','Vu Thi Hoa','1992-01-28','Female','0956789012','Hai Phong, Vietnam');

INSERT INTO Doctors VALUES
('D001','Nguyen Van Minh','Nội',10,500.00),
('D002','Tran Thi Lan','Ngoại',15,700.00),
('D003','Le Hoang Nam','Nhi',8,400.00),
('D004','Pham Quang Huy','Tim mạch',20,900.00),
('D005','Vu Thi Mai','Da liễu',5,350.00),
('D006','Nguyen Thanh Tung','Thần kinh',12,800.00),
('D007','Do Minh Khoa','Chấn thương',7,450.00),
('D008','Bui Ngoc Anh','Sản khoa',18,850.00);

INSERT INTO Appointments VALUES
(1,'P001','D001','2025-03-01 08:00:00','Completed'),
(2,'P002','D002','2025-03-01 09:30:00','Completed'),
(3,'P003','D003','2025-03-02 10:00:00','Scheduled'),
(4,'P004','D004','2025-03-02 14:00:00','Completed'),
(5,'P005','D005','2025-03-03 15:30:00','Cancelled');

INSERT INTO Payments VALUES
(1,1,'Cash','2025-03-01 08:45:00',500.00),
(2,2,'Credit Card','2025-03-01 10:00:00',700.00),
(3,4,'Bank Transfer','2025-03-02 15:00:00',900.00),
(4,7,'Credit Card','2025-03-04 11:00:00',700.00),
(5,9,'Cash','2025-03-05 14:00:00',850.00);

UPDATE Patients
SET phone = '0999888777'
WHERE patient_id = 'P003';

UPDATE Doctors
SET years_of_experience = years_of_experience + 1, consultation_fee = consultation_fee * 1.2
WHERE doctor_id = 'D001';

DELETE FROM Appointments
WHERE status = 'Cancelled'
AND appointment_date < '2025-03-01';

SELECT doctor_id, full_name, specialization
FROM Doctors
WHERE years_of_experience > 5;

SELECT patient_id, full_name, phone
FROM Patients
WHERE full_name LIKE '%Nguyen%';

SELECT appointment_id, appointment_date, status
FROM Appointments
ORDER BY appointment_date ASC;

SELECT *
FROM Payments
WHERE payment_method = 'Cash'
LIMIT 3;

SELECT doctor_id, full_name
FROM Doctors
LIMIT 3 OFFSET 1;

SELECT a.appointment_id, p.full_name AS patient_name, d.full_name AS doctor_name, a.status
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Completed';

SELECT d.doctor_id, d.full_name, a.appointment_id
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id;

SELECT payment_method, SUM(amount) AS Total_Revenue
FROM Payments
GROUP BY payment_method;

SELECT doctor_id, full_name, consultation_fee
FROM Doctors
WHERE consultation_fee > (
    SELECT AVG(consultation_fee) FROM Doctors
);


