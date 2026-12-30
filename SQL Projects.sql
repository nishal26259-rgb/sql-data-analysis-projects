--1) A customer has provided sales data containing information about customer purchases, as shown in the table below.
+------------+-----------+--------------+----------+---------+
| CustomerID | ProductID | PurchaseDate | Quantity | Revenue |
+------------+-----------+--------------+----------+---------+
|          1 | A         | 2023-01-01   |        5 |  100.00 |
|          2 | B         | 2023-01-02   |        3 |   50.00 |
|          3 | A         | 2023-01-03   |        2 |   30.00 |
|          4 | C         | 2023-01-03   |        1 |   20.00 |
|          1 | B         | 2023-01-04   |        4 |   80.00 |
+------------+-----------+--------------+----------+---------+

Your task IS TO :
•	Calculate total revenue
•	Calculate total sales BY product 
•	Find top customer BY Revenue

--PROJECT 1: Market Analysis

CREATE DATABASE Market_Analysis;

CREATE TABLE Market_Analysis (
    CustomerID INT,
    ProductID VARCHAR(10),
    PurchaseDate DATE,
    Quantity INT,
    Revenue DECIMAL(10,2)
);

INSERT INTO Market_Analysis
(CustomerID, ProductID, PurchaseDate, Quantity, Revenue)
VALUES
(1, 'A', '2023-01-01', 5, 100.00),
(2, 'B', '2023-01-02', 3, 50.00),
(3, 'A', '2023-01-03', 2, 30.00),
(4, 'C', '2023-01-03', 1, 20.00),
(1, 'B', '2023-01-04', 4, 80.00);

SELECT*FROM market_analysis

--calculate total revenue
SELECT sum(revenue) AS Total_Revenue FROM market_analysis

--calculate total sales by product
SELECT ProductID,SUM(Revenue) AS Total_Sales
FROM Market_Analysis
GROUP BY ProductID
ORDER BY Total_Sales DESC;

--find the top customers by revenue
SELECT CustomerID,SUM(Revenue) AS Total_Revenue
FROM Market_Analysis
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 1;

--2) Analyze ad performance and identify the top-performing ads based on click-through rate (CTR). Write an SQL query to retrieve the top performing ads based on their CTR.

+------+-------+--------+-------+
| adId | VIEWS | clicks | COST  |
+------+-------+--------+-------+
|    1 |  1000 |     50 | 20.50 |
|    2 |   800 |     30 | 15.20 |
|    3 |  1200 |     80 | 25.70 |
|    4 |   600 |     20 | 10.90 |
|    5 |  1500 |    120 | 40.30 |
+------+-------+--------+-------+

Calculate the click-through rate (CTR) OF EACH ad BY dividing the number OF clicks BY the number OF views. The CTR represents the percentage OF users who clicked ON the ad AFTER seeing it. Higher CTR VALUES indicates better ad performance.

PROJECT 2: Top Performence Ads

CREATE TABLE Ads (
    adId INT,
    VIEWS INT,
    clicks INT,
    COST DECIMAL(10,2)
);

SELECT*FROM ads
INSERT INTO Ads (adId, VIEWS, clicks, COST)
VALUES
(1, 1000, 50, 20.50),
(2, 800, 30, 15.20),
(3, 1200, 80, 25.70),
(4, 600, 20, 10.90),
(5, 1500, 120, 40.30);

SELECT*FROM ads

--calculate the CTR

SELECT
    adId,
    VIEWS,
    clicks,
    ROUND(
        (clicks::DECIMAL / VIEWS) * 100,2) AS CTR
FROM Ads;

--find the top performing advertisement
SELECT
    adId,
    VIEWS,
    clicks,
    ROUND(
        (clicks::DECIMAL / VIEWS) * 100,2) AS CTR
FROM Ads
ORDER BY CTR DESC
LIMIT 1;

--3) You are given a table named “Emails”, which contains various email records with other relevant information such as name and phone number. However, the table may contain duplicate email records. Your task is to identify and remove these duplicate email records, ensuring that only one instance of each unique email address is kept in the table.

+----+--------+--------------------+------------+
| id | NAME   | email              | phone      |
+----+--------+--------------------+------------+
| 1 | Rahul  | rahul@example.com  | 9876543210 |
| 2 | Rohit | rohit@example.com | 8765432109 |
| 3 | Suresh | rahul@example.com | 7654321098 |
| 4 | Manish | manish@example.com | 6543210987 |
| 5 | Amit   | amit@example.com   | 5432109876 |
| 6 | Rahul | rahul@example.com | 4321098765 |
+----+--------+--------------------+------------+

--PROJECT 3: delete duplicate email

CREATE TABLE Emails (
    id INT PRIMARY KEY,
    NAME VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15)
);

INSERT INTO Emails
(id, NAME, email, phone)
VALUES
(1, 'Rahul', 'rahul@example.com', '9876543210'),
(2, 'Rohit', 'rohit@example.com', '8765432109'),
(3, 'Suresh', 'rahul@example.com', '7654321098'),
(4, 'Manish', 'manish@example.com', '6543210987'),
(5, 'Amit', 'amit@example.com', '5432109876'),
(6, 'Rahul', 'rahul@example.com', '4321098765');

SELECT*FROM emails

--identify duplicate email
SELECT email,COUNT(*) AS Total_Count
FROM Emails
GROUP BY email
HAVING COUNT(*) > 1;

--delete duplicate record
WITH Duplicate_Emails AS 
(SELECT id,ROW_NUMBER() OVER (PARTITION BY email ORDER BY id) AS rn FROM Emails)
DELETE FROM Emails
WHERE id IN (SELECT id FROM Duplicate_Emails WHERE rn > 1);

SELECT*FROM emails



--4) You are given a table named “Names” that contains a column named “Name” which stores the names of individuals. However, the names in this column have some inconsistencies, such as incorrect capitalization or spacing errors. 
Your task IS TO fix these issues AND UPDATE the TABLE WITH the corrected names.

NAMES:
+--------------+
| NAME         |
+--------------+
| rAVI kUMAR   |
| priya sharma |
| amit PATEL   |
| NEHA gupta   |
+--------------+

--PROJECT 4: fix names in a table

CREATE TABLE NAMES (
    NAME VARCHAR(100)
);

INSERT INTO NAMES (NAME)
VALUES
('rAVI kUMAR'),
('priya sharma'),
('amit PATEL'),
('NEHA gupta');

SELECT*FROM NAMES

UPDATE NAMES SET NAME = INITCAP(TRIM(NAME));

SELECT*FROM NAMES



--5) Analyse user engagement to find the most engaging posts and users based on the given conditions.
Retrieve the comprehensive count OF likes, COMMENTS, AND shares garnered BY a specific post identified BY its UNIQUE post ID
Calculate the mean number OF reactions, encompassing likes, COMMENTS, AND shares per DISTINCT USER WITHIN a designated 
Identify the three most engaging posts, measured BY the AGGREGATE sum OF reactions, WITHIN the PRECEDING week
Posts:
+---------+-----------------------------------------+---------------------+
| post_id | post_content                            | post_date           |
+---------+-----------------------------------------+---------------------+
|       1 | Lorem ipsum dolor sit amet...           | 2023-08-25 10:00:00 |
|       2 | Exploring the beauty OF nature...       | 2023-08-26 15:30:00 |
|       3 | Unveiling the latest tech trends...     | 2023-08-27 12:00:00 |
|       4 | Journey INTO the world OF literature... | 2023-08-28 09:45:00 |
|       5 | Capturing the essence OF city life...   | 2023-08-29 16:20:00 |
+---------+-----------------------------------------+---------------------+

UserReactions:
+-------------+---------+---------+---------------+---------------------+
| reaction_id | user_id | post_id | reaction_type | reaction_date       |
+-------------+---------+---------+---------------+---------------------+
|           1 |     101 |       1 | LIKE          | 2023-08-25 10:15:00 |
|           2 |     102 |       1 | COMMENT       | 2023-08-25 11:30:00 |
|           3 |     103 |       1 | SHARE         | 2023-08-26 12:45:00 |
|           4 |     101 |       2 | LIKE          | 2023-08-26 15:45:00 |
|           5 |     102 |       2 | COMMENT       | 2023-08-27 09:20:00 |
|           6 |     104 |       2 | LIKE          | 2023-08-27 10:00:00 |
|           7 |     105 |       3 | COMMENT       | 2023-08-27 14:30:00 |
|           8 |     101 |       3 | LIKE          | 2023-08-28 08:15:00 |
|           9 |     103 |       4 | LIKE          | 2023-08-28 10:30:00 |
|          10 |     105 |       4 | SHARE         | 2023-08-29 11:15:00 |
|          11 |     104 |       5 | LIKE          | 2023-08-29 16:30:00 |
|          12 |     101 |       5 | COMMENT       | 2023-08-30 09:45:00 |
+-------------+---------+---------+---------------+---------------------+

--PROJECT 5: user engegement analysis

CREATE TABLE Posts (
    post_id INT PRIMARY KEY,
    post_content TEXT,
    post_date TIMESTAMP
);

INSERT INTO Posts
(post_id, post_content, post_date)
VALUES
(1, 'Lorem ipsum dolor sit amet',
 '2023-08-25 10:00:00'),

(2, 'Exploring the beauty of nature',
 '2023-08-26 15:30:00'),

(3, 'Unveiling the latest tech trends',
 '2023-08-27 12:00:00'),

(4, 'Journey into the world of literature',
 '2023-08-28 09:45:00'),

(5, 'Capturing the essence of city life',
 '2023-08-29 16:20:00');
 
 SELECT*FROM posts
 
 CREATE TABLE UserReactions (
    reaction_id INT PRIMARY KEY,
    user_id INT,
    post_id INT,
    reaction_type VARCHAR(20),
    reaction_date TIMESTAMP,
    FOREIGN KEY (post_id)
        REFERENCES Posts(post_id)
);

INSERT INTO UserReactions
(reaction_id, user_id, post_id,
 reaction_type, reaction_date)
VALUES
(1, 101, 1, 'like', '2023-08-25 10:15:00'),
(2, 102, 1, 'comment', '2023-08-25 11:30:00'),
(3, 103, 1, 'share', '2023-08-26 12:45:00'),
(4, 101, 2, 'like', '2023-08-26 15:45:00'),
(5, 102, 2, 'comment', '2023-08-27 09:20:00'),
(6, 104, 2, 'like', '2023-08-27 10:00:00'),
(7, 105, 3, 'comment', '2023-08-27 14:30:00'),
(8, 101, 3, 'like', '2023-08-28 08:15:00'),
(9, 103, 4, 'like', '2023-08-28 10:30:00'),
(10, 105, 4, 'share', '2023-08-29 11:15:00'),
(11, 104, 5, 'like', '2023-08-29 16:30:00'),
(12, 101, 5, 'comment', '2023-08-30 09:45:00');

SELECT*FROM userreactions

--find likes,comments and shares for a specific post
SELECT post_id,reaction_type,COUNT(*) AS Total_Reactions
FROM UserReactions 
WHERE post_id = 1
GROUP BY post_id, reaction_type;

--Find the top three most engaging posts
SELECT p.post_id,p.post_content,COUNT(r.reaction_id) AS Total_Engagement
FROM Posts p
JOIN UserReactions r
    ON p.post_id = r.post_id
WHERE p.post_date >=
      TIMESTAMP '2023-08-30 09:45:00'
      - INTERVAL '7 days'
  AND p.post_date <=
      TIMESTAMP '2023-08-30 09:45:00'
GROUP BY p.post_id, p.post_content
ORDER BY Total_Engagement DESC, p.post_id
LIMIT 3;

--average reactions per distinct user in a date range
SELECT ROUND(COUNT(*)::NUMERIC / NULLIF(COUNT(DISTINCT user_id), 0), 2)
       AS avg_reactions_per_user
FROM UserReactions
WHERE reaction_date >= '2023-08-25'
  AND reaction_date <  '2023-09-01';