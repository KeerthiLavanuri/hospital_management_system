create database hospital1
use hospital1;
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    city VARCHAR(50)
);
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50),
    department_id INT
);
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id)
);
CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    treatment_name VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY(patient_id) REFERENCES Patients(patient_id)
);
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY(patient_id) REFERENCES Patients(patient_id)
);
INSERT INTO Departments VALUES
(1,'Cardiology'),
(2,'Neurology'),
(3,'Orthopedics');
INSERT INTO Doctors VALUES
(101,'Dr. Sharma','Cardiologist',1),
(102,'Dr. Reddy','Neurologist',2),
(103,'Dr. Kumar','Orthopedic',3);
INSERT INTO Patients VALUES
(1,'Rahul',25,'Male','9876543210','Hyderabad'),
(2,'Priya',22,'Female','9876543211','Bangalore'),
(3,'Arjun',30,'Male','9876543212','Chennai');
INSERT INTO Appointments VALUES
(1,1,101,'2026-06-01'),
(2,2,102,'2026-06-02'),
(3,3,103,'2026-06-03');
INSERT INTO Treatments VALUES
(1,1,'Heart Checkup',5000),
(2,2,'Brain Scan',8000),
(3,3,'Bone Surgery',15000);
INSERT INTO Billing VALUES
(1,1,5000,'Paid'),
(2,2,8000,'Pending'),
(3,3,15000,'Paid');
SELECT p.patient_name,
       d.doctor_name,
       a.appointment_date
FROM Patients p
JOIN Appointments a
ON p.patient_id = a.patient_id
JOIN Doctors d
ON a.doctor_id = d.doctor_id;
SELECT SUM(total_amount) AS Total_Revenue
FROM Billing;
SELECT COUNT(*) AS Total_Patients
FROM Patients;
SELECT MAX(treatment_cost) AS Highest_Cost
FROM Treatments;
SELECT *
FROM Billing
WHERE payment_status = 'Pending';
SELECT department_id,
       COUNT(*) AS Doctor_Count
FROM Doctors
GROUP BY department_id;
SELECT p.patient_name,
       b.total_amount
FROM Patients p
JOIN Billing b
ON p.patient_id = b.patient_id
WHERE payment_status='Paid';
SELECT AVG(treatment_cost) AS Avg_Cost
FROM Treatments;
