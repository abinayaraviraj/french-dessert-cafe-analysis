-- How many places did I list in each city?
SELECT area, COUNT(*) AS total_places
FROM places
GROUP BY area
ORDER BY total_places DESC;

-- How do the cities compare on French items and ratings?
SELECT area,
       COUNT(*) AS total_places,
       SUM(crepes = 'yes') AS crepes,
       SUM(macarons = 'yes') AS macarons,
       SUM(croissants = 'yes') AS croissants,
       ROUND(AVG(rating), 2) AS avg_rating
FROM places
GROUP BY area;

-- Which Southlake places have the lowest ratings?
SELECT name, rating, "number of reviews"
FROM places
WHERE area = 'Southlake'
ORDER BY rating;

-- What price levels are common in each city?
SELECT area, "price level", COUNT(*) AS places
FROM places
GROUP BY area, "price level"
ORDER BY area, places DESC;
