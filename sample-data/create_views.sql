-- Made-up sample data for practice. Run in a Databricks SQL cell (or SQL editor) before solving.
-- For PySpark, load a view in the same notebook: spark.table("employees")

CREATE OR REPLACE TEMP VIEW employees AS
SELECT * FROM VALUES
 (1,'Asha','Data',90000,CAST(NULL AS INT)),
 (2,'Ravi','Data',120000,1),
 (3,'Meena','Data',120000,1),
 (4,'John','HR',60000,5),
 (5,'Sara','HR',75000,CAST(NULL AS INT)),
 (6,'Imran','Sales',80000,CAST(NULL AS INT)),
 (7,'Neha','Sales',70000,6),
 (8,'Vikram','Data',100000,1),
 (9,'Priya','Data',85000,1)
AS t(emp_id, name, department, salary, manager_id);

CREATE OR REPLACE TEMP VIEW orders AS
SELECT order_id, customer, CAST(order_date AS DATE) AS order_date, amount FROM VALUES
 (101,'Anil','2026-11-01',500),
 (102,'Bina','2026-11-01',900),
 (103,'Anil','2026-11-02',300),
 (104,'Chet','2026-11-03',700),
 (105,'Bina','2026-11-04',400),
 (106,'Anil','2026-11-05',800),
 (106,'Anil','2026-11-05',800),
 (107,'Chet','2026-11-08',200)
AS t(order_id, customer, order_date, amount);

CREATE OR REPLACE TEMP VIEW customers AS
SELECT * FROM VALUES
 ('Anil','Pune'), ('Bina','Delhi'), ('Chet','Pune'), ('Divya','Chennai')
AS t(customer, city);
