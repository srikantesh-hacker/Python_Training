USE master;
GO

IF DB_ID('TMS_Data') IS NOT NULL
BEGIN
    ALTER DATABASE TMS_Data
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE TMS_Data;
END;
GO

CREATE DATABASE TMS_Data;
GO

USE TMS_Data;
GO

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT,
    Fee DECIMAL(10,2)
);

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    City VARCHAR(100) DEFAULT 'Bangalore'
);
CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT NOT NULL FOREIGN KEY REFERENCES Course(Course_ID),
    Trainer_ID INT NOT NULL FOREIGN KEY REFERENCES Trainer(Trainer_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL FOREIGN KEY REFERENCES Learner(Learner_ID),
    Course_ID INT NOT NULL FOREIGN KEY REFERENCES Course(Course_ID),
    Batch_ID INT NOT NULL FOREIGN KEY REFERENCES Batch(Batch_ID),
    Enrollment_Date DATE DEFAULT GETDATE()
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent'))
);

CREATE TABLE Assessment_Score (
    Score_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
    Assessment_Name VARCHAR(100),
    Score DECIMAL(5,2) CHECK (Score BETWEEN 0 AND 100)
);

INSERT INTO Course (Course_ID, Course_Name, Duration_Days, Fee) VALUES
    (1, 'Python Foundation', 23, 15000),
    (2, 'Java Full Stack', 30, 20000),
    (3, 'Data Analytics', 25, 18000);

INSERT INTO Trainer (Trainer_ID, Trainer_Name, Email) VALUES
    (1, 'Bhavna Joshi', 'bhavna@gmail.com'),
    (2, 'Amit Sharma', 'amit.trainer@gmail.com'),
    (3, 'Neha Verma', 'neha.trainer@gmail.com');

INSERT INTO Batch (Batch_ID, Batch_Name, Course_ID, Trainer_ID) VALUES
    (101, 'Python Batch 2026', 1, 1),
    (102, 'Java Batch 2026', 2, 2),
    (103, 'Analytics Batch 2026', 3, 3);
INSERT INTO Learner (Learner_ID, Learner_Name, Email, Age, City) VALUES
    (101, 'Aarav', 'aarav@gmail.com', 22, 'Chennai'),
    (102, 'Priya', 'priya@gmail.com', 23, 'Coimbatore'),
    (103, 'Karthik', 'karthik@gmail.com', 24, 'Bengaluru'),
    (104, 'Meera', 'meera@gmail.com', 22, 'Hyderabad'),
    (105, 'Ravi', 'ravi@gmail.com', 25, 'Pali');

INSERT INTO Enrollment (Enrollment_ID, Learner_ID, Course_ID, Batch_ID, Enrollment_Date) VALUES
    (1, 101, 1, 101, '2026-12-14'),
    (2, 102, 1, 101, '2026-12-14'),
    (3, 103, 2, 102, '2026-12-15'),
    (4, 104, 2, 102, '2026-12-15'),
    (5, 105, 3, 103, '2026-12-16');

INSERT INTO Attendance (Attendance_ID, Enrollment_ID, Attendance_Date, Status) VALUES
    (1, 1, '2026-12-18', 'Present'),
    (2, 2, '2026-12-18', 'Present'),
    (3, 3, '2026-12-18', 'Absent'),
    (4, 4, '2026-12-18', 'Present'),
    (5, 5, '2026-12-18', 'Absent');

INSERT INTO Assessment_Score (Score_ID, Enrollment_ID, Assessment_Name, Score) VALUES
    (1, 1, 'SQL Assessment', 85),
    (2, 2, 'SQL Assessment', 90),
    (3, 3, 'Java Assessment', 78),
    (4, 4, 'Java Assessment', 88),
    (5, 5, 'Analytics Assessment', 92);

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

select L.Learner_Name,
       C.Course_Name,
       E.Enrollment_Date
from Enrollment E
Inner join Learner L
    On E.Learner_ID = L.Learner_ID inner join Course C on E.Course_ID=c.Course_ID;