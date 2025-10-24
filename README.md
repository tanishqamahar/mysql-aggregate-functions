# SQL Aggregation & Grouping - Ready Project (MySQL)

## Overview
This small project demonstrates aggregate functions and grouping in MySQL using a sample `employees` table.
It includes:
- `schema.sql` : creates the database and table.
- `data.sql`   : sample INSERT statements.
- `queries.sql`: example queries demonstrating SUM, COUNT, AVG, GROUP BY, HAVING, ROUND, DISTINCT.
- `employees.csv`: same sample data in CSV (optional import).
- `README.md`: this file.

## How to use
1. Extract the zip.
2. Open MySQL Workbench or use MySQL CLI.
   - To run via CLI:
     ```bash
     mysql -u your_user -p < schema.sql
     mysql -u your_user -p your_db_name < data.sql
     mysql -u your_user -p your_db_name < queries.sql
     ```
   - Or open each `.sql` in MySQL Workbench and execute.
3. `queries.sql` contains example queries and comments. Try modifying data and re-running queries.

## What is included (summary)
- Demonstrates GROUP BY, HAVING, COUNT(*), COUNT(column), COUNT(DISTINCT ...), SUM, AVG, ROUND, filtering groups, grouping by multiple columns.
- Small dataset of 10 employees across departments and locations.

## Notes
- Designed for MySQL 5.7+ and compatible with MySQL 8.
- No external tools required.
