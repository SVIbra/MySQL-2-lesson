USE sales
CREATE TABLE
    income_stats (
        id INT PRIMARY KEY AUTO_INCREMENT,
        employee VARCHAR(50),
        department VARCHAR(50),
        salary INT
    );

INSERT INTO
    income_stats (employee, department, salary)
VALUES
    ("Ali", "IT", 1200),
    ("Vali", "IT", 1500),
    ("Ulugbek", "IT", 1100),
    ("Madina", "HR", 800),
    ("Gulnoza", "HR", 900),
    ("Sardor", "Finance", 1600);

SELECT
    department,
    MAX(salary) AS total
FROM
    income_stats
GROUP BY
    department;

SELECT
    department,
    AVG(salary) AS total
FROM
    income_stats
GROUP BY
    department
HAVING
    total > 1000;

SELECT
    *
FROM
    income_stats
WHERE
    department = "IT";

SELECT
    department,
    COUNT(*)
FROM
    income_stats
GROUP BY
    department;

SELECT
    SUM(salary) AS total_salary
FROM
    income_stats
WHERE
    department = "HR";