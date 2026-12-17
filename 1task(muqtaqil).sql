CREATE DATABASE sales;

use sales
CREATE TABLE
    sales_basic (
        id INT PRIMARY KEY AUTO_INCREMENT,
        product VARCHAR(50),
        quantity INT,
        price INT
    );

INSERT INTO
    sales_basic (product, quantity, price)
VALUES
    ("Apple", 5, 3000),
    ("Apple", 2, 3000),
    ("Banana", 10, 2000),
    ("Banana", 3, 2000),
    ("Orange", 7, 2500),
    ("Orange", 4, 2500);

SELECT
    product,
    SUM(quantity)
FROM
    sales_basic
GROUP BY
    product;

SELECT
    product,
    COUNT(*)
FROM
    sales_basic
GROUP BY
    product;

SELECT
    product,
    AVG(price)
FROM
    sales_basic
GROUP BY
    product;

SELECT
    *
FROM
    sales_basic
WHERE
    quantity > 5;

SELECT
    product,
    SUM(quantity) AS total_quantity
FROM
    sales_basic
GROUP BY
    product
HAVING
    total_quantity > 6;