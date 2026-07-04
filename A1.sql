CREATE TABLE IF NOT EXISTS Restaurant (
    name TEXT,
    neighbourhood TEXT,
    cuisine TEXT,
    review REAL,
    price TEXT,
    health TEXT
);

INSERT INTO Restaurant (name, neighbourhood, cuisine, review, price, health)
VALUES
('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

--1) Distinct neighbourhoods
SELECT DISTINCT neighbourhood
FROM Restaurant;

--2) Distinct Cuisine Types
SELECT DISTINCT cuisine
FROM Restaurant;

--3) Chinese Takeout Options--
Select *
FROM Restaurant
WHERE cuisine = 'Chinese';

--4) Restaurants with reviews 4 and above
SELECT *
FROM Restaurant
WHERE review >= 4.0;

--5)Italian Restaurants with $$ to $$$
SELECT *
FROM Restaurant 
HWHERE cuisine = 'Italian'
    AND price IN ('$$', '$$$');

-- Top 4 restaurants based on reviews
SELECT *
FROM Restaurant
ORDER BY review DESC
LIMIT 4;

-- Restaurants in Midtown, Downtown or Chinatown
SELECT *
FROM Restaurant
WHERE neighbourhood IN ('Midtown', 'Downtown', 'Chinatown')

-- Restaurant name contains 'Candy'
SELECT *
FROM Restaurant 
WHERE name LIKE '%CANDY%';

SELECT *
FROM Restaurant 
WHERE health = '' OR health is NULL;