CREATE DATABASE TMS_Practical;
GO

USE TMS_Practical;
GO
CREATE TABLE Learner_Practical
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);

CREATE TABLE Course_Practical
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Fee DECIMAL(10,2) CHECK (Fee > 0)
);

CREATE TABLE Trainer_Practical
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Enrollment_Practical
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,

    FOREIGN KEY (Learner_ID)
    REFERENCES Learner_Practical(Learner_ID),

    FOREIGN KEY (Course_ID)
    REFERENCES Course_Practical(Course_ID)
);
INSERT INTO Learner_Practical
(Learner_ID, Learner_Name, Email, City)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Coimbatore'),
(3, 'Rahul Raj', 'rahul@gmail.com', 'Chennai'),
(4, 'Divya S', 'divya@gmail.com', 'Salem');

INSERT INTO Course_Practical
(Course_ID, Course_Name, Fee)
VALUES
(101, 'SQL Server', 5000),
(102, 'MongoDB', 4500);

INSERT INTO Trainer_Practical
(Trainer_ID, Trainer_Name, Email)
VALUES
(201, 'Karthik', 'karthik@gmail.com'),
(202, 'Meena', 'meena@gmail.com');

INSERT INTO Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(301, 1, 101),
(302, 2, 102);

SELECT * FROM Learner_Practical;

SELECT * FROM Course_Practical;

SELECT * FROM Trainer_Practical;

SELECT * FROM Enrollment_Practical;

SELECT *
FROM Learner_Practical
WHERE City = 'Chennai';

UPDATE Course_Practical
SET Fee = 6000
WHERE Course_ID = 101;

SELECT * FROM Course_Practical;

DELETE FROM Learner_Practical
WHERE Learner_ID = 4;

SELECT * FROM Learner_Practical;

INSERT INTO Enrollment_Practical
VALUES (303, 999, 101);