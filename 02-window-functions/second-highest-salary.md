# Second-highest salary

## Question

Find the second-highest distinct salary. Return one column named `second_highest_salary`.

## Sample data

Made-up data. Run this in a Databricks SQL cell before solving.

```sql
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
```

## Expected output

| second_highest_salary |
|---|
| 100000 |

## My answer

Try it yourself before opening this.

<details>
<summary>Show my answer</summary>

### SQL

**Approach:** Rank salaries from highest to lowest and keep rank 2. Change the number to get any other position.

**Watch out:** `ROW_NUMBER` would give the two 120000 rows numbers 1 and 2, returning the wrong value. `DISTINCT` removes repeats when several people share the second-highest salary. If there is no second distinct salary, this returns no rows.

```sql
WITH ranked AS (
  SELECT salary,
         DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
  FROM employees
)
SELECT DISTINCT salary AS second_highest_salary
FROM ranked
WHERE rnk = 2;
```

### PySpark

**Approach:** Rank salaries from highest to lowest with `dense_rank`, keep rank 2 and return the distinct value.

**Watch out:** A window without `partitionBy` moves all rows into one partition. That is fine for this small table but slow on large data.

```python
from pyspark.sql import functions as F, Window

employees_df = spark.table("employees")

ranked = employees_df.withColumn(
    "rnk",
    F.dense_rank().over(Window.orderBy(F.col("salary").desc()))
)

second_highest = (
    ranked
    .filter(F.col("rnk") == 2)
    .select(F.col("salary").alias("second_highest_salary"))
    .distinct()
)

display(second_highest)
```

</details>
