SELECT 
    COALESCE(t1.column1, t2.column1) AS column1,
    COALESCE(t1.column2, t2.column2) AS column2,
    COALESCE(t1.column3, t2.column3) AS column3
FROM 
    table1 t1
LEFT JOIN 
    table2 t2 ON t1.id = t2.id
WHERE 
    t1.column1 IS NULL OR t1.column2 IS NULL OR t1.column3 IS NULL
UNION ALL
SELECT 
    COALESCE(t3.column1, t4.column1) AS column1,
    COALESCE(t3.column2, t4.column2) AS column2,
    COALESCE(t3.column3, t4.column3) AS column3
FROM 
    table3 t3
RIGHT JOIN 
    table4 t4 ON t3.id = t4.id
WHERE 
    t3.column1 IS NULL OR t3.column2 IS NULL OR t3.column3 IS NULL
UNION ALL
SELECT 
    COALESCE(t5.column1, t6.column1) AS column1,
    COALESCE(t5.column2, t6.column2) AS column2,
    COALESCE(t5.column3, t6.column3) AS column3
FROM 
    table5 t5
FULL OUTER JOIN 
    table6 t6 ON t5.id = t6.id
WHERE 
    t5.column1 IS NULL OR t5.column2 IS NULL OR t5.column3 IS NULL
    OR t6.column1 IS NULL OR t6.column2 IS NULL OR t6.column3 IS NULL
ORDER BY 
    column1, column2, column3
LIMIT 100
OFFSET 0; 

CREATE TABLE table1 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

CREATE TABLE table2 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

CREATE TABLE table3 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

CREATE TABLE table4 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

CREATE TABLE table5 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

CREATE TABLE table6 (
    id INT PRIMARY KEY,
    column1 INT,
    column2 VARCHAR(255),
    column3 DATE
);

INSERT INTO table1 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, NULL, 'text3', '2020-01-03');

INSERT INTO table2 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, 30, NULL, '2020-01-03');

INSERT INTO table3 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, NULL, 'text3', '2020-01-03');

INSERT INTO table4 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, 30, NULL, '2020-01-03');

INSERT INTO table5 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, NULL, 'text3', '2020-01-03');

INSERT INTO table6 (id, column1, column2, column3) 
VALUES (1, 10, 'text1', '2020-01-01'),
       (2, 20, 'text2', '2020-01-02'),
       (3, 30, NULL, '2020-01-03');