

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
INSERT INTO Department VALUES
(101,'IT'),
(102,'HR'),
(103,'Sales'),
(104,'Finance');

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id)
    REFERENCES Department(dept_id)
);

INSERT INTO Employee VALUES
(1,'Zeel',101,50000),
(2,'Rahul',101,60000),
(3,'Priya',102,45000),
(4,'Amit',103,70000),
(5,'Neha',103,55000),
(6,'Ravi',103,65000),
(7,'Pooja',103,62000),
(8,'Karan',104,58000);


SELECT dept_id,
       MAX(salary) AS HighestSalary
FROM Employee
GROUP BY dept_id;


SELECT dept_id,
       COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY dept_id
HAVING COUNT(*) > 3;

SELECT dept_id,
       COUNT(*) AS TotalEmployees
FROM Employee
GROUP BY dept_id;


SELECT dept_id,
       SUM(salary) AS TotalSalary
FROM Employee
GROUP BY dept_id;


