# Day 23 - MySQL Set Operators

## What are Set Operators?

Set operators in MySQL combine the result sets of two or more `SELECT` queries into a single result set. Unlike `JOIN`s, which combine columns horizontally from related tables, set operators stack rows vertically.

---

## Rules for Using Set Operators

For any set operator (`UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT`) to work, the participating `SELECT` statements must follow these rules:

1. **Same Number of Columns:** Every `SELECT` statement must have the exact same number of columns.
2. **Compatible Data Types:** Corresponding columns in each `SELECT` must have compatible data types (e.g., `INT` with `INT` or `BIGINT`, `VARCHAR` with `VARCHAR`).
3. **Column Names:** The column names of the final result set are taken from the **first** `SELECT` statement.
4. **ORDER BY & LIMIT:** `ORDER BY` and `LIMIT` can only be applied at the very end of the combined query (unless individual `SELECT` statements are wrapped in parentheses).

---

## Types of Set Operators in MySQL

### 1. `UNION`
Combines the result sets of two or more `SELECT` queries and **removes duplicate rows**.

```sql
SELECT column1, column2 FROM table1
UNION
SELECT column1, column2 FROM table2;
```

- **Performance Note:** `UNION` performs an implicit `DISTINCT` sort/hash to eliminate duplicates, which makes it slower than `UNION ALL` on large datasets.

---

### 2. `UNION ALL`
Combines the result sets of two or more `SELECT` queries and **keeps all rows, including duplicates**.

```sql
SELECT column1, column2 FROM table1
UNION ALL
SELECT column1, column2 FROM table2;
```

- **Performance Note:** Faster than `UNION` because no duplicate-removal step is performed. Use `UNION ALL` whenever duplicates are acceptable or known not to exist.

---

### 3. `INTERSECT` *(MySQL 8.0.31+)*
Returns only the rows that are **common to both** `SELECT` result sets (duplicates are removed by default; `INTERSECT ALL` keeps duplicates).

```sql
SELECT column1, column2 FROM table1
INTERSECT
SELECT column1, column2 FROM table2;
```

> **Alternative for MySQL < 8.0.31:** Use `INNER JOIN` or `WHERE ... IN (...)`.

---

### 4. `EXCEPT` *(MySQL 8.0.31+)*
Returns the rows from the **first** `SELECT` result set that are **not present** in the second `SELECT` result set (duplicates are removed by default; `EXCEPT ALL` keeps duplicates).

```sql
SELECT column1, column2 FROM table1
EXCEPT
SELECT column1, column2 FROM table2;
```

> **Alternative for MySQL < 8.0.31:** Use `LEFT JOIN ... WHERE right_table.id IS NULL` or `NOT EXISTS`.

---

## Quick Comparison

| Operator | Duplicates | Order Matters? | MySQL Version |
| :--- | :--- | :--- | :--- |
| `UNION` | Removed | No | All versions |
| `UNION ALL` | Kept | No | All versions |
| `INTERSECT` | Removed (unless `ALL`) | No | 8.0.31+ |
| `EXCEPT` | Removed (unless `ALL`) | **Yes** (A − B ≠ B − A) | 8.0.31+ |

---

## Files in This Repository

- [set_operators.sql](./set_operators.sql) — Complete runnable SQL script with sample tables, seed data, and queries for all set operators.
