SELECT area, COUNT(*) AS total_places
FROM places
GROUP BY area
ORDER BY total_places DESC;

SELECT area, COUNT(*) AS crepe_places
FROM places
WHERE crepes = 'yes'
GROUP BY area
ORDER BY crepe_places DESC;

SELECT area, SUM(crepes = 'yes') AS crepe_places
FROM places
GROUP BY area
ORDER BY crepe_places DESC;

SELECT area, SUM(macarons = 'yes') AS macaron_places
FROM places
GROUP BY area
ORDER BY macaron_places DESC;

SELECT area, SUM(croissants = 'yes') AS croissants_places
FROM places
GROUP BY area
ORDER BY croissants_places DESC;

SELECT area,
					COUNT(*) AS total_places,
					SUM(crepes = 'yes') AS crepes, 
					SUM(macarons = 'yes') AS macarons,
					SUM(croissants = 'yes') AS croissants,
					ROUND(AVG(rating), 2) AS avg_rating
FROM places
GROUP BY area;

SELECT name, rating, "number of reviews"
FROM places
WHERE area = 'Southlake'
ORDER BY rating;

SELECT ROUND(AVG(rating), 2) AS avg_rating
FROM places
WHERE area = 'Southlake' AND rating > 4.0;

SELECT area, "price level", COUNT (*) AS places
FROM places
GROUP BY area, "price level"
ORDER BY area, places DESC;

--How many places did i list in each city?
SELECT area, COUNT(*) AS total_places
FROM places
GROUP BY area;
					

