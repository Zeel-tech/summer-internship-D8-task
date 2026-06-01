CREATE TABLE salesman (
    salesman_id INT PRIMARY KEY,
    sname VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(4,2)
);


INSERT INTO salesman VALUES
(5001,'James Hoog','New York',0.15),
(5002,'Nail Knite','Paris',0.13),
(5005,'Pit Alex','London',0.11),
(5006,'Mc Lyon','Paris',0.14),
(5007,'Paul Adam','Rome',0.13),
(5003,'Lauson Hen','San Jose',0.12);


CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT,
    FOREIGN KEY (salesman_id)
    REFERENCES salesman(salesman_id)
);



INSERT INTO customer VALUES
(3002,'Nick Rimando','New York',100,5001),
(3005,'Graham Zusi','California',200,5002),
(3001,'Brad Guzan','London',NULL,5005),
(3004,'Fabian Johnson','Paris',300,5006),
(3007,'Brad Davis','New York',200,5001),
(3009,'Geoff Cameron','Berlin',100,5003),
(3008,'Julian Green','London',300,5002);



CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT,
    FOREIGN KEY (customer_id)
    REFERENCES customer(customer_id),
    FOREIGN KEY (salesman_id)
    REFERENCES salesman(salesman_id)
);


INSERT INTO orders VALUES
(70001,150.50,'2012-10-05',3005,5002),
(70009,270.65,'2012-09-10',3001,5005),
(70002,65.26,'2012-10-05',3002,5001),
(70004,110.50,'2012-08-17',3009,5003),
(70007,948.50,'2012-09-10',3005,5002),
(70005,2400.60,'2012-07-27',3007,5001),
(70008,5760.00,'2012-09-10',3002,5001);






SELECT s.sname AS Salesman,
       c.cust_name AS Customer,
       s.city
FROM salesman s
JOIN customer c
ON s.city = c.city;


SELECT o.ord_no,
       o.purch_amt,
       c.cust_name,
       c.city
FROM orders o
JOIN customer c
ON o.customer_id = c.customer_id
WHERE o.purch_amt BETWEEN 500 AND 2000;


SELECT c.cust_name,
       s.sname,
       s.commission
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id;


SELECT c.cust_name,
       c.city,
       s.sname,
       s.commission
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id
WHERE s.commission > 0.12;


SELECT c.cust_name,
       c.city,
       s.sname,
       s.city,
       s.commission
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id
WHERE s.commission > 0.12
AND c.city <> s.city;



SELECT o.ord_no,
       o.ord_date,
       o.purch_amt,
       c.cust_name,
       c.grade,
       s.sname,
       s.commission
FROM orders o
JOIN customer c
ON o.customer_id = c.customer_id
JOIN salesman s
ON c.salesman_id = s.salesman_id;


SELECT c.cust_name,
       c.city,
       o.ord_no,
       o.ord_date,
       o.purch_amt
FROM customer c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.purch_amt BETWEEN 500 AND 2000;


SELECT c.cust_name,
       c.city,
       s.sname,
       s.commission
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id
WHERE s.commission > 0.12;


SELECT c.cust_name,
       c.city,
       c.grade,
       s.sname,
       o.ord_no,
       o.ord_date,
       o.purch_amt
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.grade < 300;

SELECT c.cust_name,
       o.ord_no,
       o.ord_date,
       o.purch_amt
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;



SELECT c.cust_name,
       s.sname,
       o.ord_no,
       o.purch_amt
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LEFT JOIN salesman s
ON c.salesman_id = s.salesman_id;


SELECT s.sname,
       c.cust_name,
       c.city
FROM salesman s
LEFT JOIN customer c
ON s.salesman_id = c.salesman_id;



SELECT s.sname,
       c.cust_name,
       c.city,
       c.grade
FROM salesman s
JOIN customer c
ON s.salesman_id = c.salesman_id;


SELECT DISTINCT c.*
FROM customer c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.grade IS NOT NULL
OR o.purch_amt > 2000;


SELECT DISTINCT c.*
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.grade IS NOT NULL
OR o.purch_amt >= 2000;



SELECT c.cust_name,
       c.city,
       s.sname
FROM customer c
JOIN salesman s
ON c.salesman_id = s.salesman_id
WHERE s.city = 'New York';


SELECT s.salesman_id,
       s.sname,
       COUNT(c.customer_id) AS TotalCustomers
FROM salesman s
LEFT JOIN customer c
ON s.salesman_id = c.salesman_id
GROUP BY s.salesman_id, s.sname;


SELECT *
FROM salesman
CROSS JOIN customer;


SELECT *
FROM salesman
CROSS JOIN customer;



SELECT *
FROM salesman s
JOIN customer c
ON s.city = c.city;
