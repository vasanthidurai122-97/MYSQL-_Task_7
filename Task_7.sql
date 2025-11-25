use studentDB;
CREATE TABLE Student_UNF(
StudentID INT,
StudentName VARCHAR(100),
Course1 VARCHAR(50),
Course2 VARCHAR(50),
Course3 VARCHAR(50)
);
 -- convert to 1NF--
 CREATE TABLE StudentCourse_1NF(
 StudentID INT,
 StudentName VARCHAR(100),
 Course VARCHAR(50)
 );
 
SELECT * FROM StudentCourse_1NF;
INSERT INTO StudentCourse_1NF (StudentID,StudentName,Course) VALUES
(1,'Kavin','HTML'),
(1,'Kavin','JAVA'),
(1,'Kavin','JS'),
(2,'Anu','ReactNative'),
(2,'Anu','MERN'),
(2,'Anu','Flutter');
-- Convert1NF into 2NF

CREATE TABLE Students_2NF (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50)
);

INSERT INTO Students_2NF VALUES (1, 'Arun');
INSERT INTO Students_2NF VALUES (2, 'Priya');


-- STUDENT COURSES TABLE
-- Composite primary key (StudentID, Course)
-- Fully dependent on the whole key → 2NF achieved

CREATE TABLE StudentCourses (
    StudentID INT,
    Course VARCHAR(50),
    PRIMARY KEY (StudentID, Course),
    FOREIGN KEY (StudentID) REFERENCES Students_2NF(StudentID)
);

SELECT * FROM StudentCourses;

INSERT INTO StudentCourses(StudentID,Course) VALUES 
(1, 'Math'),
(1, 'English'),
(1, 'Science'),
(2, 'Tamil'),
(2, 'Math');

DESC StudentCourses;
SELECT * FROM StudentCourses;

-- Task 2 sample Data 3Nf --
  -- Create a table--
  
  use StudentDB;
  CREATE TABLE Employee_UNF(
  EmpID INT,
  EmpName VARCHAR(50),
  DeptName VARCHAR(50),
  DeptLocation VARCHAR(50),
  Project1 VARCHAR(50),
  Project2 VARCHAR(50)
  );
  
  -- Sample Data --
  INSERT INTO Employee_UNF(EmpId,EmpName,DeptName,DeptLocation,Project1,Project2) VALUES
(1, 'Arun',  'IT', 'Chennai', 'Payroll', 'Security'),
(2, 'Priya', 'HR', 'Mumbai',  'Hiring',  'Training');

SELECT * FROM Employee_UNF;
  
   -- Convert UNF into 1NF--
   
CREATE TABLE Employee_1NF (
    EmpID INT,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    DeptLocation VARCHAR(50),
    Project VARCHAR(50)
);
INSERT INTO Employee_1NF VALUES
(1, 'Arun',  'IT', 'Chennai', 'Payroll'),
(1, 'Arun',  'IT', 'Chennai', 'Security'),
(2, 'Priya', 'HR', 'Mumbai',  'Hiring'),
(2, 'Priya', 'HR', 'Mumbai',  'Training');

-- Convert 1NF into 2NF--

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50)
);

INSERT INTO Employees VALUES
(1, 'Arun', 'IT'),
(2, 'Priya', 'HR');

CREATE TABLE EmployeeProjects (
    EmpID INT,
    Project VARCHAR(50),
    PRIMARY KEY (EmpID, Project),
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

INSERT INTO EmployeeProjects VALUES
(1, 'Payroll'),
(1, 'Security'),
(2, 'Hiring'),
(2, 'Training');

  -- Convert 2NF into 3NF --
  
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    DeptLocation VARCHAR(50)
);

INSERT INTO Departments VALUES
(10, 'IT', 'Chennai'),
(20, 'HR', 'Mumbai');

-- Update Employee Table --

DROP TABLE EmployeeProjects;
DROP TABLE Employees;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- Insert clean 3NF data
INSERT INTO Employees VALUES
(1, 'Arun', 10),
(2, 'Priya', 20);


create database productsDB;
use productsDB;
show databases;
create table orders(
id int primary key,
product_name varchar(100),
quantity int,
price decimal(10,2)
);
desc orders;
insert into orders(id,product_name,quantity,price) values
(1, "Horlicks",4,253.00),
(2, "Boost",3,323.00),
(3, "Complan",6,373.00),
(4, "HealthMix",4,450.00),
(5, "Lactogen",7,578.00),
(6, "Ceralac",2,328.00);
desc orders;
select * from orders;

 -- 1. Find the AVG() --
   SELECT AVG(quantity * price ) AS AvgOrderAmount
   FROM orders;
   
-- 2. Group by Product_name and Total sale --
  SELECT product_name,
  SUM(quantity * price) AS total_sales FROM orders
  GROUP BY product_name;
  
-- 3.Sort the grouped product totalsale--
   SELECT product_name,
   SUM(quantity * price) AS total_sales From orders
   GROUP BY product_name
   ORDER BY total_sales DESC;
   




   
  





