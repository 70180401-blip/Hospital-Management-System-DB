CREATE DATABASE HMS;
USE HMS;
CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Location VARCHAR(100)
);

-- 2. Doctor Table
CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    Phone VARCHAR(15),
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL
);

-- 3. Staff Table
CREATE TABLE Staff (
    Staff_ID INT PRIMARY KEY,
    Staff_Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50),
    Phone VARCHAR(15),
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL
);

-- 4. Patient Table (Decomposed Address for 1NF compliance)
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Date_of_Birth DATE,
    Gender VARCHAR(10),
    Phone VARCHAR(15),
    Street VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50)
);

-- 5. Appointment Table
CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY,
    App_Date DATE NOT NULL,
    Appointment_Time TIME NOT NULL,
    Status VARCHAR(20),
    Patient_ID INT,
    Doctor_ID INT,
    Staff_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID) ON DELETE SET NULL,
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID) ON DELETE SET NULL
);

-- 6. Room Table
CREATE TABLE Room (
    Room_ID INT PRIMARY KEY,
    Room_Number VARCHAR(10) NOT NULL,
    Bed_Number VARCHAR(10),
    Status VARCHAR(20)
);

-- 7. Admission Table
CREATE TABLE Admission (
    Admission_ID INT PRIMARY KEY,
    Admission_Date DATE NOT NULL,
    Discharge_Date DATE,
    Patient_ID INT,
    Doctor_ID INT,
    Room_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID) ON DELETE SET NULL,
    FOREIGN KEY (Room_ID) REFERENCES Room(Room_ID) ON DELETE SET NULL
);

-- 8. Prescription Table
CREATE TABLE Prescription (
    Prescription_ID INT PRIMARY KEY,
    Prescription_Date DATE NOT NULL,
    Diagnosis VARCHAR(255),
    Notes TEXT,
    Patient_ID INT,
    Appointment_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID) ON DELETE SET NULL
);

-- 9. Medicine Table
CREATE TABLE Medicine (
    Medicine_ID INT PRIMARY KEY,
    Medicine_Name VARCHAR(100) NOT NULL,
    Unit_Price DECIMAL(10, 2) NOT NULL,
    Stock_Status VARCHAR(20)
);

-- 10. Prescription_Medicine (Bridge Table for Many-to-Many Relationship)
CREATE TABLE Prescription_Medicine (
    Prescription_ID INT,
    Medicine_ID INT,
    PRIMARY KEY (Prescription_ID, Medicine_ID),
    FOREIGN KEY (Prescription_ID) REFERENCES Prescription(Prescription_ID) ON DELETE CASCADE,
    FOREIGN KEY (Medicine_ID) REFERENCES Medicine(Medicine_ID) ON DELETE CASCADE
);

-- 11. Billing Table
CREATE TABLE Billing (
    Billing_ID INT PRIMARY KEY,
    Bill_Date DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Patient_ID INT,
    Admission_ID INT,
    Staff_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Admission_ID) REFERENCES Admission(Admission_ID) ON DELETE SET NULL,
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID) ON DELETE SET NULL
);

-- 12. Payment Table
CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY,
    Amount_Paid DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(20),
    Billing_ID INT,
    FOREIGN KEY (Billing_ID) REFERENCES Billing(Billing_ID) ON DELETE CASCADE
);

-- 13. Treatment History Table
CREATE TABLE Treatment_History (
    Treatment_ID INT PRIMARY KEY,
    Treatment_Date DATE NOT NULL,
    Patient_ID INT,
    Doctor_ID INT,
    Prescription_ID INT,
    Billing_ID INT,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID) ON DELETE SET NULL,
    FOREIGN KEY (Prescription_ID) REFERENCES Prescription(Prescription_ID) ON DELETE SET NULL,
    FOREIGN KEY (Billing_ID) REFERENCES Billing(Billing_ID) ON DELETE SET NULL
);

-- Department Table
INSERT INTO Department (Department_ID, Dept_Name, Description, Location) VALUES
(1, 'Cardiology', 'Heart and vascular care', 'Block A, 2nd Floor'),
(2, 'Pediatrics', 'Children healthcare specialist', 'Block B, 1st Floor'),
(3, 'Orthopedics', 'Bone and joint treatment', 'Block A, Ground Floor'),
(4, 'General Medicine', 'General healthcare services', 'Block C, 1st Floor'),
(5, 'Neurology', 'Brain and nervous system care', 'Block A, 3rd Floor');

-- Doctor Table
INSERT INTO Doctor (Doctor_ID, Doctor_Name, Specialization, Phone, Department_ID) VALUES
(101, 'Dr. Ahmed Raza', 'Cardiologist', '0300-1111111', 1),
(102, 'Dr. Ayesha Khan', 'Pediatrician', '0300-2222222', 2),
(103, 'Dr. Muhammad Bilal', 'Orthopedic Surgeon', '0300-3333333', 3),
(104, 'Dr. Fatima Noor', 'General Physician', '0300-4444444', 4),
(105, 'Dr. Ali Hassan', 'Neurologist', '0300-5555555', 5);

-- Staff Table
INSERT INTO Staff (Staff_ID, Staff_Name, Role, Phone, Department_ID) VALUES
(201, 'Nurse Sana Malik', 'Head Nurse', '0311-1111111', 4),
(202, 'Nurse Hamza Javed', 'ICU Nurse', '0311-2222222', 1),
(203, 'Usman Tariq', 'Receptionist', '0311-3333333', 4),
(204, 'Hina Akram', 'Billing Officer', '0311-4444444', 4),
(205, 'Nurse Maryam Asif', 'Pediatric Nurse', '0311-5555555', 2);

-- Patient Table
INSERT INTO Patient (Patient_ID, Name, Date_of_Birth, Gender, Phone, Street, City, State) VALUES
(1, 'Muhammad Abdullah', '2004-05-12', 'Male', '0321-1000001', 'Model Town', 'Lahore', 'Punjab'),
(2, 'Ayesha Bibi', '1998-08-21', 'Female', '0321-1000002', 'Johar Town', 'Lahore', 'Punjab'),
(3, 'Ali Hamza', '2015-03-10', 'Male', '0321-1000003', 'Satellite Town', 'Rawalpindi', 'Punjab'),
(4, 'Fatima Zahra', '1980-07-15', 'Female', '0321-1000004', 'Gulshan-e-Iqbal', 'Karachi', 'Sindh'),
(5, 'Hassan Raza', '1975-01-18', 'Male', '0321-1000005', 'Hayatabad', 'Peshawar', 'KPK'),
(6, 'Maryam Noor', '1999-11-20', 'Female', '0321-1000006', 'Cantt', 'Lahore', 'Punjab'),
(7, 'Bilal Ahmed', '1988-02-14', 'Male', '0321-1000007', 'DHA', 'Lahore', 'Punjab'),
(8, 'Sana Javed', '1992-04-30', 'Female', '0321-1000008', 'Bahria Town', 'Rawalpindi', 'Punjab'),
(9, 'Usman Khalid', '1985-06-22', 'Male', '0321-1000009', 'G-10', 'Islamabad', 'ICT'),
(10, 'Iqra Khan', '2000-09-05', 'Female', '0321-1000010', 'F-8', 'Islamabad', 'ICT'),
(11, 'Talha Siddiqui', '1970-12-12', 'Male', '0321-1000011', 'North Nazimabad', 'Karachi', 'Sindh'),
(12, 'Laiba Ahmed', '1996-03-18', 'Female', '0321-1000012', 'Defence', 'Karachi', 'Sindh'),
(13, 'Zain Ul Abidin', '1982-10-25', 'Male', '0321-1000013', 'People Colony', 'Faisalabad', 'Punjab'),
(14, 'Mahnoor Fatima', '2008-07-09', 'Female', '0321-1000014', 'Civil Lines', 'Multan', 'Punjab'),
(15, 'Owais Khan', '1990-05-11', 'Male', '0321-1000015', 'Cantt', 'Multan', 'Punjab'),
(16, 'Rabia Akhtar', '1984-08-28', 'Female', '0321-1000016', 'Jinnah Colony', 'Sialkot', 'Punjab'),
(17, 'Shahzaib Ali', '1978-04-14', 'Male', '0321-1000017', 'University Road', 'Peshawar', 'KPK'),
(18, 'Kiran Malik', '1993-01-17', 'Female', '0321-1000018', 'Saddar', 'Rawalpindi', 'Punjab'),
(19, 'Adeel Hussain', '1969-02-20', 'Male', '0321-1000019', 'Madina Town', 'Faisalabad', 'Punjab'),
(20, 'Hamid Iqbal', '1981-09-29', 'Male', '0321-1000020', 'Askari', 'Lahore', 'Punjab');

INSERT INTO Appointment (Appointment_ID, App_Date, Appointment_Time, Status, Patient_ID, Doctor_ID, Staff_ID) VALUES
(1001, '2026-05-10', '09:00:00', 'Completed', 1, 104, 203),
(1002, '2026-05-10', '10:00:00', 'Completed', 2, 104, 203),
(1003, '2026-05-11', '11:00:00', 'Completed', 3, 102, 203),
(1004, '2026-05-11', '14:00:00', 'Completed', 4, 101, 203),
(1005, '2026-05-12', '09:30:00', 'Completed', 5, 105, 203),
(1006, '2026-05-12', '10:30:00', 'Completed', 6, 103, 203),
(1007, '2026-05-13', '08:45:00', 'Completed', 7, 103, 203),
(1008, '2026-05-13', '13:15:00', 'Completed', 8, 101, 203),
(1009, '2026-05-14', '15:00:00', 'Completed', 9, 104, 203),
(1010, '2026-05-14', '16:00:00', 'Completed', 10, 105, 203),
(1011, '2026-05-15', '09:15:00', 'Completed', 11, 104, 203),
(1012, '2026-05-15', '11:30:00', 'Completed', 12, 104, 203),
(1013, '2026-05-15', '14:30:00', 'Completed', 13, 104, 203),
(1014, '2026-05-16', '10:00:00', 'Completed', 14, 102, 203),
(1015, '2026-05-16', '11:00:00', 'Completed', 15, 103, 203),
(1016, '2026-05-16', '13:00:00', 'Completed', 16, 101, 203),
(1017, '2026-05-17', '09:00:00', 'Completed', 17, 104, 203),
(1018, '2026-05-17', '10:30:00', 'Completed', 18, 104, 203),
(1019, '2026-05-17', '14:00:00', 'Completed', 19, 103, 203),
(1020, '2026-05-17', '15:30:00', 'Completed', 20, 101, 203);

INSERT INTO Room (Room_ID, Room_Number, Bed_Number, Status) VALUES
(301, '101A', 'Bed-1', 'Occupied'),
(302, '101B', 'Bed-2', 'Available'),
(303, '202A', 'Bed-1', 'Occupied'),
(304, '202B', 'Bed-2', 'Occupied'),
(305, '305A', 'Bed-1', 'Available');

INSERT INTO Admission (Admission_ID, Admission_Date, Discharge_Date, Patient_ID, Doctor_ID, Room_ID) VALUES
(4001, '2026-05-11', '2026-05-14', 4, 101, 301),
(4002, '2026-05-12', '2026-05-15', 5, 105, 303),
(4003, '2026-05-13', '2026-05-16', 7, 103, 304),
(4004, '2026-05-13', NULL, 8, 101, 301), -- Still admitted
(4005, '2026-05-17', NULL, 20, 101, 303); -- Just admitted

INSERT INTO Prescription (Prescription_ID, Prescription_Date, Diagnosis, Notes, Patient_ID, Appointment_ID) VALUES
(5001, '2026-05-10', 'Common Cold', 'Rest and stay hydrated', 1, 1001),
(5002, '2026-05-10', 'Seasonal Allergies', 'Take daily in morning', 2, 1002),
(5003, '2026-05-11', 'Strep Throat', 'Complete full course', 3, 1003),
(5004, '2026-05-11', 'Hypertension Crisis', 'Admit immediately to ward', 4, 1004),
(5005, '2026-05-12', 'Migraine Chronic', 'Avoid bright lights', 5, 1005),
(5006, '2026-05-12', 'Ankle Sprain', 'Apply ice packs frequently', 6, 1006),
(5007, '2026-05-13', 'Fractured Wrist', 'Cast applied. Keep dry.', 7, 1007),
(5008, '2026-05-13', 'Arrhythmia', 'Monitor vitals round-the-clock', 8, 1008),
(5009, '2026-05-14', 'Mild Gastritis', 'Avoid spicy food items', 9, 1009),
(5010, '2026-05-14', 'Tension Headache', 'Stress management suggested', 10, 1010),
(5011, '2026-05-15', 'Vitamin D Deficiency', 'Weekly capsule dose', 11, 1011),
(5012, '2026-05-15', 'Acute Bronchitis', 'Use inhaler if breathing hard', 12, 1012),
(5013, '2026-05-15', 'Fatigue Stress', 'Work-life balance needed', 13, 1013),
(5014, '2026-05-16', 'Pediatric Fever', 'Keep room well ventilated', 14, 1014),
(5015, '2026-05-16', 'Lower Back Pain', 'Physiotherapy required', 15, 1015),
(5016, '2026-05-16', 'Angina Pectoris', 'Keep nitroglycerin handy', 16, 1016),
(5017, '2026-05-17', 'Acid Reflux', 'Do not lie down right after food', 17, 1017),
(5018, '2026-05-17', 'Mild Anxiety', 'Daily meditation steps', 18, 1018),
(5019, '2026-05-17', 'Knee Osteoarthritis', 'Avoid heavy lifting weights', 19, 1019),
(5020, '2026-05-17', 'Coronary Artery Disease', 'Urgent bypass evaluation', 20, 1020);
INSERT INTO Medicine (Medicine_ID, Medicine_Name, Unit_Price, Stock_Status) VALUES
(601, 'Panadol 500mg', 20.00, 'In Stock'),
(602, 'Augmentin 625mg', 120.00, 'In Stock'),
(603, 'Concor 5mg', 35.00, 'In Stock'),
(604, 'Brufen 400mg', 25.00, 'In Stock'),
(605, 'Lipiget 20mg', 45.00, 'In Stock'),
(606, 'Rigix 10mg', 18.00, 'In Stock');
INSERT INTO Prescription_Medicine (Prescription_ID, Medicine_ID) VALUES
(5001, 601), (5002, 606), (5003, 602), (5004, 603), (5005, 604),
(5006, 604), (5007, 601), (5008, 603), (5009, 601), (5010, 604),
(5011, 601), (5012, 602), (5013, 601), (5014, 601), (5015, 604),
(5016, 603), (5017, 601), (5018, 606), (5019, 604), (5020, 605);


INSERT INTO Billing (Billing_ID, Bill_Date, Amount, Patient_ID, Admission_ID, Staff_ID) VALUES
(7001, '2026-05-10', 50.00, 1, NULL, 204),
(7002, '2026-05-10', 55.00, 2, NULL, 204),
(7003, '2026-05-11', 60.00, 3, NULL, 204),
(7004, '2026-05-14', 1200.00, 4, 4001, 204), -- Includes Admission Charge
(7005, '2026-05-15', 1500.00, 5, 4002, 204), -- Includes Admission Charge
(7006, '2026-05-12', 45.00, 6, NULL, 204),
(7007, '2026-05-16', 850.00, 7, 4003, 204),  -- Includes Admission Charge
(7008, '2026-05-13', 200.00, 8, 4004, 204),  -- Interim Bill
(7009, '2026-05-14', 50.00, 9, NULL, 204),
(7010, '2026-05-14', 75.00, 10, NULL, 204),
(7011, '2026-05-15', 50.00, 11, NULL, 204),
(7012, '2026-05-15', 65.00, 12, NULL, 204),
(7013, '2026-05-15', 50.00, 13, NULL, 204),
(7014, '2026-05-16', 40.00, 14, NULL, 204),
(7015, '2026-05-16', 90.00, 15, NULL, 204),
(7016, '2026-05-16', 110.00, 16, NULL, 204),
(7017, '2026-05-17', 50.00, 17, NULL, 204),
(7018, '2026-05-17', 80.00, 18, NULL, 204),
(7019, '2026-05-17', 95.00, 19, NULL, 204),
(7020, '2026-05-17', 500.00, 20, 4005, 204); -- Advance Deposit Bill


INSERT INTO Payment (Payment_ID, Amount_Paid, Status, Billing_ID) VALUES
(8001, 50.00, 'Paid', 7001),
(8002, 55.00, 'Paid', 7002),
(8003, 60.00, 'Paid', 7003),
(8004, 1200.00, 'Paid', 7004),
(8005, 1500.00, 'Paid', 7005),
(8006, 45.00, 'Paid', 7006),
(8007, 850.00, 'Paid', 7007),
(8008, 0.00, 'Pending', 7008), -- Pending payment
(8009, 50.00, 'Paid', 7009),
(8010, 75.00, 'Paid', 7010),
(8011, 50.00, 'Paid', 7011),
(8012, 65.00, 'Paid', 7012),
(8013, 50.00, 'Paid', 7013),
(8014, 40.00, 'Paid', 7014),
(8015, 90.00, 'Paid', 7015),
(8016, 110.00, 'Paid', 7016),
(8017, 50.00, 'Paid', 7017),
(8018, 80.00, 'Paid', 7018),
(8019, 95.00, 'Paid', 7019),
(8020, 500.00, 'Paid', 7020);


INSERT INTO Treatment_History (Treatment_ID, Treatment_Date, Patient_ID, Doctor_ID, Prescription_ID, Billing_ID) VALUES
(9001, '2026-05-10', 1, 104, 5001, 7001),
(9002, '2026-05-10', 2, 104, 5002, 7002),
(9003, '2026-05-11', 3, 102, 5003, 7003),
(9004, '2026-05-14', 4, 101, 5004, 7004),
(9005, '2026-05-15', 5, 105, 5005, 7005),
(9006, '2026-05-12', 6, 103, 5006, 7006),
(9007, '2026-05-16', 7, 103, 5007, 7007),
(9008, '2026-05-13', 8, 101, 5008, 7008),
(9009, '2026-05-14', 9, 104, 5009, 7009),
(9010, '2026-05-14', 10, 105, 5010, 7010),
(9011, '2026-05-15', 11, 104, 5011, 7011),
(9012, '2026-05-15', 12, 104, 5012, 7012),
(9013, '2026-05-15', 13, 104, 5013, 7013),
(9014, '2026-05-16', 14, 102, 5014, 7014),
(9015, '2026-05-16', 15, 103, 5015, 7015),
(9016, '2026-05-16', 16, 101, 5016, 7016),
(9017, '2026-05-17', 17, 104, 5017, 7017),
(9018, '2026-05-17', 18, 104, 5018, 7018),
(9019, '2026-05-17', 19, 103, 5019, 7019),
(9020, '2026-05-17', 20, 101, 5020, 7020);
SELECT * FROM Patient;
SELECT * FROM doctor;
SELECT * FROM Appointment;
SELECT Doctor_Name, Specialization FROM Doctor;
SELECT Name, Phone FROM Patient;
SELECT COUNT(*) AS Total_Patients FROM Patient;
SELECT COUNT(*) AS Total_Doctors FROM Doctor;
SELECT AVG(Amount) AS Avg_Bill FROM Billing;
SELECT MAX(Amount) AS Max_Bill FROM Billing;
SELECT MIN(Amount) AS Min_Bill FROM Billing;
SELECT SUM(Amount) AS Total_Revenue FROM Billing;
SELECT City, COUNT(*) AS Total_Patients
FROM Patient
GROUP BY City;
SELECT Department_ID, COUNT(*) AS Total_Doctors
FROM Doctor
GROUP BY Department_ID;
SELECT Patient_ID, SUM(Amount) AS Total_Bill
FROM Billing
GROUP BY Patient_ID;
SELECT City, COUNT(*) AS Total_Patients
FROM Patient
GROUP BY City
HAVING COUNT(*) > 2;

-- Patients with total bill greater than 200
SELECT Patient_ID, SUM(Amount) AS Total_Bill
FROM Billing
GROUP BY Patient_ID
HAVING SUM(Amount) > 200;

-- Add tax (10%) to billing amount
SELECT Billing_ID, Amount, Amount * 0.10 AS Tax, Amount + (Amount * 0.10) AS Total_With_Tax
FROM Billing;

-- Medicine price after discount (5%)
SELECT Medicine_Name, Unit_Price,
       Unit_Price * 0.05 AS Discount,
       Unit_Price - (Unit_Price * 0.05) AS Final_Price
FROM Medicine;

-- Patients who have highest bill
SELECT Name
FROM Patient
WHERE Patient_ID = (
    SELECT Patient_ID
    FROM Billing
    WHERE Amount = (SELECT MAX(Amount) FROM Billing)
);

-- Doctors who handled more than 3 appointments
SELECT Doctor_Name
FROM Doctor
WHERE Doctor_ID IN (
    SELECT Doctor_ID
    FROM Appointment
    GROUP BY Doctor_ID
    HAVING COUNT(*) > 3
);

-- Medicines used in prescriptions
SELECT Medicine_Name
FROM Medicine
WHERE Medicine_ID IN (
    SELECT Medicine_ID FROM Prescription_Medicine
);

SELECT Patient.Name, Appointment.App_Date, Doctor.Doctor_Name
FROM Appointment
INNER JOIN Patient ON Appointment.Patient_ID = Patient.Patient_ID
INNER JOIN Doctor ON Appointment.Doctor_ID = Doctor.Doctor_ID;

SELECT Patient.Name, Billing.Amount
FROM Patient
LEFT JOIN Billing ON Patient.Patient_ID = Billing.Patient_ID;

SELECT Patient.Name, Billing.Amount
FROM Patient
LEFT JOIN Billing ON Patient.Patient_ID = Billing.Patient_ID

UNION

SELECT Patient.Name, Billing.Amount
FROM Patient
RIGHT JOIN Billing ON Patient.Patient_ID = Billing.Patient_ID;

-- Patient → Appointment → Doctor
SELECT P.Name, A.App_Date, D.Doctor_Name
FROM Patient P
JOIN Appointment A ON P.Patient_ID = A.Patient_ID
JOIN Doctor D ON A.Doctor_ID = D.Doctor_ID;

-- Patient → Prescription → Medicine
SELECT P.Name, M.Medicine_Name
FROM Patient P
JOIN Prescription PR ON P.Patient_ID = PR.Patient_ID
JOIN Prescription_Medicine PM ON PR.Prescription_ID = PM.Prescription_ID
JOIN Medicine M ON PM.Medicine_ID = M.Medicine_ID;

-- Billing → Patient → Staff
SELECT B.Billing_ID, P.Name, S.Staff_Name, B.Amount
FROM Billing B
JOIN Patient P ON B.Patient_ID = P.Patient_ID
JOIN Staff S ON B.Staff_ID = S.Staff_ID;

CREATE VIEW Patient_View AS
SELECT 
    P.Patient_ID,
    P.Name,
    P.Phone,
    A.App_Date,
    D.Doctor_Name,
    B.Amount AS Bill_Amount
FROM Patient P
LEFT JOIN Appointment A ON P.Patient_ID = A.Patient_ID
LEFT JOIN Doctor D ON A.Doctor_ID = D.Doctor_ID
LEFT JOIN Billing B ON P.Patient_ID = B.Patient_ID;

CREATE VIEW Doctor_View AS
SELECT 
    D.Doctor_ID,
    D.Doctor_Name,
    D.Specialization,
    A.App_Date,
    P.Name AS Patient_Name
FROM Doctor D
JOIN Appointment A ON D.Doctor_ID = A.Doctor_ID
JOIN Patient P ON A.Patient_ID = P.Patient_ID;

CREATE VIEW Admin_View AS
SELECT 
    P.Name AS Patient,
    D.Doctor_Name,
    A.App_Date,
    B.Amount,
    Pay.Status
FROM Patient P
JOIN Appointment A ON P.Patient_ID = A.Patient_ID
JOIN Doctor D ON A.Doctor_ID = D.Doctor_ID
JOIN Billing B ON P.Patient_ID = B.Patient_ID
JOIN Payment Pay ON B.Billing_ID = Pay.Billing_ID;