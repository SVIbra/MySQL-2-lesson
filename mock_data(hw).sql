CREATE DATABASE transport_routes_db;

USE transport_routes_db;

CREATE TABLE
    routes (
        id INT AUTO_INCREMENT PRIMARY KEY,
        route_number VARCHAR(10) NOT NULL,
        start_point VARCHAR(50) NOT NULL,
        end_point VARCHAR(50) NOT NULL,
        duration_min INT NOT NULL,
        distance_km DECIMAL(5, 1) NOT NULL,
        ticket_price DECIMAL(5, 2) NOT NULL,
        bus_type VARCHAR(20) NOT NULL
    );

INSERT INTO
    routes (
        route_number,
        start_point,
        end_point,
        duration_min,
        distance_km,
        ticket_price,
        bus_type
    )
VALUES
    (
        '12',
        'Chilonzor',
        'Buyuk Ipak Yoli',
        45,
        18.5,
        18.00,
        'Shahar'
    ),
    (
        '21A',
        'Chorsu',
        'Sergeli',
        55,
        22.3,
        18.00,
        'Shahar'
    ),
    (
        '75',
        'Yunusobod',
        'Chilonzor',
        60,
        25.0,
        18.00,
        'Shahar'
    ),
    (
        '37',
        'Olmazor',
        'Beruniy',
        30,
        12.5,
        18.00,
        'Elektr'
    ),
    (
        '45',
        'Qoyliq',
        'Chorsu',
        40,
        16.8,
        18.00,
        'Shahar'
    ),
    (
        '67',
        'Sergeli',
        'Yunusobod',
        70,
        29.5,
        20.00,
        'Tezyurar'
    ),
    (
        '80',
        'Chilonzor',
        'Toshkent vokzali',
        35,
        14.2,
        18.00,
        'Elektr'
    ),
    (
        '18',
        'Minor',
        'Amir Temur xiyoboni',
        25,
        9.5,
        18.00,
        'Elektr'
    ),
    (
        '99',
        'Aeroport',
        'Chorsu',
        50,
        21.0,
        25.00,
        'Tezyurar'
    ),
    (
        '51',
        'Qorasuv',
        'Sergeli',
        65,
        27.4,
        18.00,
        'Shahar'
    ),
    (
        '23A',
        'Yashnobod',
        'Chilonzor',
        48,
        19.6,
        20.00,
        'Shahar'
    ),
    (
        '105',
        'Toshkent vokzali',
        'Yunusobod',
        42,
        17.3,
        25.00,
        'Tezyurar'
    );

SELECT
    *
FROM
    routes
ORDER BY
    ticket_price;

SELECT
    *
FROM
    routes
ORDER BY
    distance_km DESC
LIMIT
    3;

SELECT
    *
FROM
    routes
WHERE
    duration_min > 30
    AND bus_type = "Shahar";

SELECT
    bus_type,
    AVG(ticket_price) AS avg_price
FROM
    routes
GROUP BY
    bus_type;