# SQL Practices

A structured record of my T-SQL learning on Microsoft SQL Server, from basic `SELECT` queries to advanced topics. It brings together my notes, sample queries and practice solutions in one place.

## Purpose

- **Learn by writing:** I run every concept myself instead of only watching it.
- **Keep a reference:** the comments explain why a query behaves the way it does, including the ones that fail.
- **Track progress:** the repository grows section by section as I move through the course.

It may also be useful to anyone starting out with SQL Server who wants short, commented examples.

## Course

The content follows this Udemy course:

**[70-461, 761: Querying Microsoft SQL Server with T-SQL](https://www.udemy.com/course/70-461-session-2-querying-microsoft-sql-server-2012/)**

> From SELECT queries to advanced. SQL Course for Server 2012, 2014, 2016, 2017, 2019, and 2022. Helps with DP-600

## How the Repository Is Organized

```text
SQL-practices/
├── Section-XX/          # One folder per course section
│   ├── Examples/        # Notes and sample queries, one file per topic
│   └── Practices/       # Solutions to the practice activities
└── README.md
```

- **Examples** are named after their topic, such as `strings.sql`. Start here to learn a concept.
- **Practices** are numbered in course order, such as `Practice-01.sql`. Each file starts with its topic.

## Learning Path

| Stage | Topics |
|---|---|
| Fundamentals | Variables, data types, functions, creating tables |
| Querying | Filtering, grouping, sorting, JOINs |
| Database objects | Views, triggers, constraints, stored procedures |
| Advanced | Subqueries, CTEs, window functions, transactions, indexes |

I am currently working on the **Fundamentals** stage.

## Getting Started

1. Install Microsoft SQL Server and SQL Server Management Studio (SSMS).
2. Clone the repository:

   ```bash
   git clone https://github.com/sevvalkayali/SQL-practices.git
   ```

3. Some scripts begin with `USE SEVVAL`. Create a database with that name, or replace it with your own.
4. Open a file in SSMS and run it block by block.

> Some statements fail on purpose to show common errors, such as arithmetic overflow. The comments nearby explain what happens.

---

**Learning by doing, one query at a time!**
