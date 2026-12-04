# sql-pyspark-practice

Daily SQL and PySpark practice: 2-3 problems, 30 minutes a day. Each solution has a short note on the approach.

## Layout

| Folder | Topic |
|---|---|
| `01-joins-aggregations/` | Joins, GROUP BY, HAVING, subqueries |
| `02-window-functions/` | ROW_NUMBER, RANK, DENSE_RANK, CTEs |
| `03-lag-lead-running-totals/` | LAG, LEAD, running totals |
| `04-interview-patterns/` | Duplicates, gaps and islands |
| `sample-data/` | Made-up tables used by the problems |

Each topic folder has a `problems.md` list. Solutions are written for Databricks, in SQL and PySpark.

## How to practise

1. Open a problem file: question, sample data and expected output.
2. Run the sample data in a Databricks SQL cell, then solve it in SQL or PySpark. In a Python cell of the same notebook, `spark.table("employees")` loads a view as a DataFrame.
3. If you're stuck, open **Show my answer** at the bottom of the file.

One file per problem, inside its topic folder, for example `02-window-functions/second-highest-salary.md`.
