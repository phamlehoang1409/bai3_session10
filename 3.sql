use session10;
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);
INSERT INTO Departments VALUES
(1,'Noi'),
(2,'Ngoai'),
(3,'Nhi');
INSERT INTO Patients VALUES
(1,'An',1),
(2,'Binh',1),
(3,'Cuong',2),
(4,'Dung',3);
INSERT INTO Invoices VALUES
(101,1,1,500.00),
(102,2,1,300.00),
(103,3,2,1000.00),
(104,4,3,700.00);

CREATE VIEW Department_Revenue_View AS
SELECT 
    Departments.Dept_Name,
    COUNT(DISTINCT Patients.Patient_ID) AS Total_Patients,
    SUM(Invoices.Amount) AS Total_Revenue
FROM Departments
JOIN Patients 
ON Departments.Dept_ID = Patients.Dept_ID
JOIN Invoices 
ON Patients.Patient_ID = Invoices.Patient_ID
GROUP BY Departments.Dept_Name;

UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Noi';
-- fix 
SELECT * 
FROM Department_Revenue_View;