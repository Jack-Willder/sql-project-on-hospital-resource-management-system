DROP DATABASE hospital_resource_management_system_backup;
CREATE DATABASE hospital_resource_management_system_backup;
use hospital_resource_management_system_backup;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender CHAR(1),
    phone VARCHAR(15)
);
INSERT INTO patients (name, age, gender, phone) VALUES
('Arun Kumar', 32, 'M', '9876543210'),
('Priya Sharma', 28, 'F', '9876543211'),
('Ravi Patel', 45, 'M', '9876543212'),
('Anita Rao', 36, 'F', '9876543213'),
('Suresh Iyer', 52, 'M', '9876543214'),
('Kavya Nair', 24, 'F', '9876543215'),
('Rahul Mehta', 39, 'M', '9876543216'),
('Divya Singh', 31, 'F', '9876543217'),
('Vikram Joshi', 47, 'M', '9876543218'),
('Neha Verma', 29, 'F', '9876543219'),
('Manoj Das', 41, 'M', '9876543250'),
('Anil Kumar', 46, 'M', '9876543220'),
('Sunitha Reddy', 34, 'F', '9876543221'),
('Prakash Menon', 55, 'M', '9876543222'),
('Aishwarya Pillai', 27, 'F', '9876543223'),
('Sanjay Malhotra', 41, 'M', '9876543224'),
('Pooja Bansal', 30, 'F', '9876543225'),
('Harish Chandra', 62, 'M', '9876543226'),
('Nandini Gupta', 29, 'F', '9876543227'),
('Kiran Rao', 38, 'M', '9876543228'),
('Megha Kulkarni', 33, 'F', '9876543229'),
('Rohit Saxena', 44, 'M', '9876543230'),
('Shalini Mishra', 36, 'F', '9876543231'),
('Vinod Nair', 58, 'M', '9876543232'),
('Anupama Das', 26, 'F', '9876543233'),
('Ajay Verma', 49, 'M', '9876543234'),
('Deepika Joshi', 31, 'F', '9876543235'),
('Balaji Subramanian', 54, 'M', '9876543236'),
('Sneha Chatterjee', 28, 'F', '9876543237'),
('Rakesh Yadav', 42, 'M', '9876543238'),
('Ishita Sen', 35, 'F', '9876543239'),
('Mohan Lal', 60, 'M', '9876543240'),
('Preethi Srinivas', 24, 'F', '9876543241'),
('Siddharth Jain', 37, 'M', '9876543242'),
('Kalyani Patil', 32, 'F', '9876543243'),
('Narayan Prasad', 65, 'M', '9876543244'),
('Tanya Kapoor', 29, 'F', '9876543245'),
('Arvind Mishra', 51, 'M', '9876543246'),
('Ritu Aggarwal', 34, 'F', '9876543247'),
('Dinesh Shetty', 47, 'M', '9876543248');

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40),
    floor INT
);
INSERT INTO departments VALUES
(1,'Emergency',1),
(2,'Cardiology',3),
(3,'Neurology',4),
(4,'Orthopedics',2),
(5,'Pediatrics',5),
(6,'Oncology',6),
(7,'Radiology',2),
(8,'ICU',1),
(9,'ENT',3),
(10,'General Medicine',2);

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    specialization VARCHAR(40),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
INSERT INTO doctors (name, specialization, department_id) VALUES
('Dr. Ramesh Gupta','Cardiologist',2),
('Dr. Sunita Menon','Neurologist',3),
('Dr. Anil Khanna','Orthopedic',4),
('Dr. Meera Iyer','Pediatrician',5),
('Dr. Karthik R','General Physician',10),
('Dr. Pooja Shah','Oncologist',6),
('Dr. Rajeev Malhotra','Radiologist',7),
('Dr. Sneha Kulkarni','ENT',9),
('Dr. Deepak N','ICU Specialist',8),
('Dr. Asha Verma','Emergency',1),
('Dr. Nitin Agarwal','Cardiologist',2),
('Dr. Farah Khan','Neurologist',3),
('Dr. Mahesh Babu','Orthopedic',4),
('Dr. Latha Srinivasan','Pediatrician',5),
('Dr. Rohan Deshpande','General Physician',10),
('Dr. Iqbal Hussain','Emergency Specialist',1),
('Dr. Ananya Roy','Oncologist',6),
('Dr. Praveen Kumar','Radiologist',7),
('Dr. Swati Patil','ENT',9),
('Dr. Joseph Thomas','ICU Specialist',8);

CREATE TABLE nurses (
    nurse_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    shift VARCHAR(10),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
INSERT INTO nurses VALUES
(1,'Lakshmi Devi',1,'Day'),
(2,'Anjali S',2,'Night'),
(3,'Rekha M',3,'Day'),
(4,'Suma R',4,'Night'),
(5,'Pavithra K',5,'Day'),
(6,'Meenakshi R',1,'Night'),
(7,'Bhavya S',2,'Day'),
(8,'Sangeetha L',3,'Night'),
(9,'Nirmala P',4,'Day'),
(10,'Kirthana V',5,'Night'),
(11,'Shalini A',6,'Day'),
(12,'Fathima Noor',1,'Day'),
(13,'Renu Thomas',8,'Night'),
(14,'Geetha M',9,'Day'),
(15,'Aparna N',10,'Night');

CREATE TABLE wards (
    ward_id INT AUTO_INCREMENT PRIMARY KEY,
    ward_type VARCHAR(20),
    total_beds INT
);
INSERT INTO wards VALUES
(1,'ICU',10),
(2,'General',25),
(3,'Emergency',15),
(4,'Pediatric',20),
(5,'Surgical',18),
(6,'Maternity',20),
(7,'Cardiac ICU',12),
(8,'Neuro ICU',10),
(9,'Orthopedic Ward',18),
(10,'Isolation Ward',8),
(11,'Recovery Ward',15),
(12,'Burns Unit',6),
(13,'Dialysis Ward',10),
(14,'Trauma Ward',14),
(15,'Day Care',12);

CREATE TABLE beds (
    bed_id INT AUTO_INCREMENT PRIMARY KEY,
    ward_id INT,
    status VARCHAR(15),
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
);
INSERT INTO beds VALUES
(1,1,'Occupied'),
(2,1,'Available'),
(3,2,'Occupied'),
(4,2,'Available'),
(5,3,'Occupied'),
(6,4,'Available'),
(7,5,'Occupied'),
(8,6,'Available'),
(9,7,'Occupied'),
(10,8,'Available'),
(11,9,'Occupied'),
(12,10,'Available'),
(13,11,'Occupied'),
(14,12,'Available'),
(15,13,'Occupied');

CREATE TABLE admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    bed_id INT,
    admission_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (bed_id) REFERENCES beds(bed_id)
);
INSERT INTO admissions VALUES
(1,1,1,'2026-02-01'),
(2,2,3,'2026-02-03'),
(3,3,5,'2026-02-05'),
(4,6,1,'2026-02-06'),
(5,7,2,'2026-02-07'),
(6,8,3,'2026-02-08'),
(7,9,4,'2026-02-09'),
(8,10,5,'2026-02-10'),
(9,11,6,'2026-02-11'),
(10,12,7,'2026-02-12'),
(11,13,8,'2026-02-13'),
(12,14,9,'2026-02-14'),
(13,15,10,'2026-02-15');

CREATE TABLE discharges (
    discharge_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_id INT,
    discharge_date DATE,
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);
INSERT INTO discharges VALUES
(1,1,'2026-02-07'),
(2,2,'2026-02-10'),
(3,3,'2026-02-08'),
(4,4,'2026-02-09'),
(5,5,'2026-02-10'),
(6,6,'2026-02-11'),
(7,7,'2026-02-12'),
(8,8,'2026-02-13'),
(9,9,'2026-02-14');

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT,
    patient_id INT,
    appointment_date DATE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO appointments VALUES
(1,1,4,'2026-02-12'),
(2,2,5,'2026-02-13'),
(3,3,6,'2026-02-14'),
(4,4,7,'2026-02-15'),
(5,5,8,'2026-02-16'),
(6,6,9,'2026-02-17'),
(7,7,10,'2026-02-18'),
(8,8,11,'2026-02-19'),
(9,9,12,'2026-02-20'),
(10,10,13,'2026-02-21'),
(11,1,14,'2026-02-22'),
(12,2,15,'2026-02-23');

CREATE TABLE equipment (
    equipment_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40),
    status VARCHAR(20)
);
INSERT INTO equipment VALUES
(1,'Ventilator','Available'),
(2,'ECG Machine','In Use'),
(3,'X-Ray Machine','Maintenance'),
(4,'Defibrillator','Available'),
(5,'Patient Monitor','In Use'),
(6,'Ultrasound Machine','Available'),
(7,'Infusion Pump','In Use'),
(8,'Syringe Pump','Available'),
(9,'Anesthesia Machine','Maintenance'),
(10,'Dialysis Machine','In Use');

CREATE TABLE equipment_allocation (
    allocation_id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT,
    department_id INT,
    allocated_date DATE,
    FOREIGN KEY (equipment_id) REFERENCES equipment(equipment_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
INSERT INTO equipment_allocation VALUES
(1,1,8,'2026-02-01'),
(2,2,2,'2026-02-02'),
(3,4,1,'2026-02-03'),
(4,5,2,'2026-02-04'),
(5,6,3,'2026-02-05'),
(6,7,4,'2026-02-06'),
(7,8,5,'2026-02-07'),
(8,9,6,'2026-02-08'),
(9,10,7,'2026-02-09');

CREATE TABLE medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(40),
    stock INT
);
INSERT INTO medicines VALUES
(1,'Paracetamol',500),
(2,'Amoxicillin',200),
(3,'Insulin',100),
(4,'Azithromycin',180),
(5,'Metformin',220),
(6,'Aspirin',300),
(7,'Cefixime',150),
(8,'Salbutamol',90),
(9,'Pantoprazole',260),
(10,'Atorvastatin',140),
(11,'Losartan',170),
(12,'Vitamin B12',400),
(13,'ORS Sachets',500);

CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    medicine_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);
INSERT INTO prescriptions VALUES
(1,1,1,1),
(2,2,2,2),
(3,3,3,3),
(4,4,4,4),
(5,5,5,5),
(6,6,6,6),
(7,7,7,7),
(8,8,8,8),
(9,9,9,9),
(10,10,10,10);

CREATE TABLE lab_tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    test_name VARCHAR(40),
    cost INT
);
INSERT INTO lab_tests VALUES
(1,'Blood Test',500),
(2,'MRI',3500),
(3,'CT Scan',2500),
(4,'Urine Test',300),
(5,'ECG',800),
(6,'Echo',2000),
(7,'Thyroid Test',900),
(8,'Liver Function Test',1200),
(9,'Kidney Function Test',1100);

CREATE TABLE test_results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    test_id INT,
    patient_id INT,
    result VARCHAR(30),
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO test_results VALUES
(1,1,1,'Normal'),
(2,2,2,'Abnormal'),
(3,3,3,'Normal'),
(4,4,4,'Normal'),
(5,5,5,'Abnormal'),
(6,6,6,'Normal'),
(7,7,7,'Normal'),
(8,8,8,'Abnormal'),
(9,9,9,'Normal');

CREATE TABLE staff_shifts (
    shift_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_name VARCHAR(50),
    shift_date DATE,
    shift_type VARCHAR(10)
);
INSERT INTO staff_shifts VALUES
(1,'Lakshmi Devi','2026-02-10','Day'),
(2,'Anjali S','2026-02-10','Night');

CREATE TABLE emergencies (
    emergency_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    severity VARCHAR(20),
    arrival_time DATETIME,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO emergencies VALUES
(1,5,'Critical','2026-02-08 22:30'),
(2,7,'Moderate','2026-02-09 09:10'),
(3,11,'Critical','2026-02-10 01:15'),
(4,12,'Moderate','2026-02-10 06:40'),
(5,13,'Critical','2026-02-11 03:30'),
(6,14,'Moderate','2026-02-11 11:20'),
(7,15,'Critical','2026-02-12 22:50');

CREATE TABLE ambulances (
    ambulance_id INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(20),
    location VARCHAR(30)
);
INSERT INTO ambulances VALUES
(1,'Available','North Zone'),
(2,'On Duty','South Zone'),
(3,'Available','East Zone'),
(4,'On Duty','West Zone'),
(5,'Available','Central Zone'),
(6,'Maintenance','South Zone');

CREATE TABLE ambulance_dispatch (
    dispatch_id INT AUTO_INCREMENT PRIMARY KEY,
    ambulance_id INT,
    emergency_id INT,
    dispatch_time DATETIME,
    FOREIGN KEY (ambulance_id) REFERENCES ambulances(ambulance_id),
    FOREIGN KEY (emergency_id) REFERENCES emergencies(emergency_id)
);
INSERT INTO ambulance_dispatch VALUES
(1,1,1,'2026-02-08 22:35'),
(2,2,3,'2026-02-10 01:20'),
(3,3,4,'2026-02-10 06:45'),
(4,4,5,'2026-02-11 03:35'),
(5,5,6,'2026-02-11 11:25');

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    amount INT,
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO billing VALUES
(1,1,12000,'Paid'),
(2,2,8500,'Pending'),
(3,3,15000,'Paid'),
(4,4,9800,'Paid'),
(5,5,22000,'Pending'),
(6,6,7600,'Paid'),
(7,7,13400,'Pending'),
(8,8,8900,'Paid'),
(9,9,17600,'Pending'),
(10,10,6400,'Paid');


-- -----------------------------------------------------QUERIES-----------------------------------------------------------------------------------------------------------------





-- 1 List all currently admitted patients
-- concepts: JOIN, WHERE
SELECT p.patient_id, p.name, a.admission_date
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
LEFT JOIN discharges d ON a.admission_id = d.admission_id
WHERE d.admission_id IS NULL;


-- 2 Count total patients per gender
-- concepts: GROUP BY, COUNT
SELECT gender, COUNT(*) AS total_patients
FROM patients
GROUP BY gender;


-- 3 Find doctors with more than 5 patients admitted
-- concepts: JOIN, GROUP BY, HAVING
SELECT d.name AS doctor_name,
       COUNT(DISTINCT a.patient_id) AS patient_count
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id
HAVING COUNT(DISTINCT a.patient_id) > 5;


-- 4 List patients who never had a lab test
-- concepts: LEFT JOIN, NULL check
SELECT p.patient_id, p.name
FROM patients p
LEFT JOIN test_results tr ON p.patient_id = tr.patient_id
WHERE tr.patient_id IS NULL;


-- 5 Get total revenue generated from lab tests
-- concepts: JOIN, SUM
SELECT SUM(lt.cost) AS total_lab_revenue
FROM test_results tr
JOIN lab_tests lt ON tr.test_id = lt.test_id;


-- 6 Find the most expensive lab test performed
-- concepts: Subquery, MAX
SELECT test_name, cost
FROM lab_tests
WHERE cost = (SELECT MAX(cost) FROM lab_tests);


-- 7 List patients admitted more than once
-- concepts: GROUP BY, HAVING
SELECT patient_id, COUNT(*) AS admission_count
FROM admissions
GROUP BY patient_id
HAVING COUNT(*) > 1;


-- 8 Beds that are currently free
-- concepts: NOT IN, Subquery
SELECT DISTINCT b.bed_id
FROM beds b
LEFT JOIN admissions a ON b.bed_id = a.bed_id
LEFT JOIN discharges d ON a.admission_id = d.admission_id
WHERE a.admission_id IS NULL
   OR d.admission_id IS NOT NULL;


-- 9 Patients who have taken an MRI test
-- concepts: JOIN, WHERE
SELECT DISTINCT p.name
FROM patients p
JOIN test_results tr ON p.patient_id = tr.patient_id
JOIN lab_tests lt ON tr.test_id = lt.test_id
WHERE lt.test_name = 'MRI';


-- 10 Average bill amount per patient
-- concepts: GROUP BY, AVG
SELECT patient_id, AVG(amount) AS avg_bill
FROM billing
GROUP BY patient_id;


-- 11 Patients whose bill exceeds hospital average
-- concepts: Subquery
SELECT *
FROM billing
WHERE amount >
(
    SELECT AVG(amount)
    FROM billing
);


-- 12 Update discharge date for a patient
-- concepts: UPDATE, WHERE
INSERT INTO discharges (admission_id, discharge_date)
SELECT a.admission_id, CURDATE()
FROM admissions a
LEFT JOIN discharges d ON a.admission_id = d.admission_id
WHERE a.patient_id = 5
  AND d.admission_id IS NULL;


-- 13 Delete cancelled lab tests (safe delete)
-- concepts: DELETE with condition
DELETE FROM test_results
WHERE result = 'Cancelled';


-- 14 Doctors who have no patients assigned
-- concepts: LEFT JOIN
SELECT d.doctor_id, d.name
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.doctor_id IS NULL;


-- 15 Total number of admissions per month
-- concepts: DATE functions, GROUP BY
SELECT MONTH(admission_date) AS month, COUNT(*) AS total_admissions
FROM admissions
GROUP BY MONTH(admission_date);


-- 16 Patients who had both Blood Test and ECG
-- concepts: INTERSECT logic using EXISTS
SELECT p.patient_id, p.name
FROM patients p
WHERE EXISTS (
    SELECT 1
    FROM test_results tr
    JOIN lab_tests lt ON tr.test_id = lt.test_id
    WHERE tr.patient_id = p.patient_id
    AND lt.test_name = 'Blood Test'
)
AND EXISTS (
    SELECT 1
    FROM test_results tr
    JOIN lab_tests lt ON tr.test_id = lt.test_id
    WHERE tr.patient_id = p.patient_id
    AND lt.test_name = 'ECG'
);


-- 17 Create a view for active admissions
-- concepts: VIEW
CREATE VIEW active_admissions AS
SELECT p.name AS patient_name,
       a.admission_date,
       b.bed_id
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
JOIN beds b ON a.bed_id = b.bed_id
LEFT JOIN discharges d ON a.admission_id = d.admission_id
WHERE d.admission_id IS NULL;
-- Usage:
SELECT * FROM active_admissions;


-- 18 Total payments received vs pending
-- concepts: SUM, CASE
SELECT
SUM(CASE WHEN payment_status = 'Paid' THEN amount ELSE 0 END) AS paid_amount,
SUM(CASE WHEN payment_status = 'Pending' THEN amount ELSE 0 END) AS pending_amount
FROM billing;


-- 19 Patients admitted under a specific department
-- concepts: Multi-table JOIN
SELECT DISTINCT p.name AS patient_name,
       dep.name AS department_name
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN departments dep ON d.department_id = dep.department_id
WHERE dep.name = 'Cardiology';


-- 20 Rank patients by total bill amount
-- concepts: Window functions (advanced SQL)
SELECT patient_id,
SUM(amount) AS total_spent,
RANK() OVER (ORDER BY SUM(amount) DESC) AS spending_rank
FROM billing
GROUP BY patient_id;
