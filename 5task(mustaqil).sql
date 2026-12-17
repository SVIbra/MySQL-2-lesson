USE sales;

CREATE TABLE
    transactions (
        id INT PRIMARY KEY AUTO_INCREMENT,
        user_name VARCHAR(50),
        category VARCHAR(50),
        amount INT
    );

INSERT INTO
    transactions (user_name, category, amount)
VALUES
    ("Aziz", "Food", 50),
    ("Aziz", "Food", 30),
    ("Aziz", "Tech", 400),
    ("Dilshod", "Food", 20),
    ("Dilshod", "Travel", 200),
    ("Shoxrux", "Tech", 900);

SELECT
    user_name,
    SUM(amount) AS total_amount
FROM
    transactions
GROUP BY
    user_name;

SELECT
    user_name,
    SUM(amount) AS total_amount
FROM
    transactions
WHERE
    category = "Tech"
GROUP BY
    user_name;

SELECT
    user_name,
    MAX(amount) AS max_amount
FROM
    transactions
GROUP BY
    user_name;

SELECT
    user_name,
    SUM(amount) AS total_amount
FROM
    transactions
GROUP BY
    user_name
HAVING
    total_amount > 300;

SELECT
    user_name,
    COUNT(DISTINCT category)
FROM
    transactions
GROUP BY
    user_name
HAVING
    COUNT(DISTINCT category) >= 2;