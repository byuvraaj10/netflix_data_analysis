--                         SCORING AND RANKING                    

-- What were the top 10 movies according to IMDB score, including TMDB score?
SELECT title, 
       imdb_score,
       tmdb_score,
       imdb_votes
FROM shows_movies.titles
WHERE type = 'MOVIE'
  AND imdb_score IS NOT NULL 
  AND imdb_votes IS NOT NULL
ORDER BY imdb_score DESC, imdb_votes DESC
LIMIT 10;

-- What were the top 10 shows according to IMDB score, including TMDB score and number of seasons?
SELECT title, 
       imdb_score,
       tmdb_score,
       seasons
FROM shows_movies.titles
WHERE type = 'SHOW'
  AND imdb_score IS NOT NULL
  AND imdb_votes IS NOT NULL
ORDER BY imdb_score DESC, imdb_votes DESC
LIMIT 10;

-- What were the bottom 10 movies according to IMDB score (filtered by minimum popularity to exclude unrated titles)?
SELECT title, 
       imdb_score,
       imdb_votes
FROM shows_movies.titles
WHERE type = 'MOVIE'
  AND imdb_score IS NOT NULL
  AND imdb_votes >= 1000 -- Added filter to show bottom-rated but still somewhat popular titles
ORDER BY imdb_score ASC
LIMIT 10;

-- What were the bottom 10 shows according to IMDB score (filtered by minimum popularity to exclude unrated titles)?
SELECT title, 
       imdb_score,
       imdb_votes
FROM shows_movies.titles
WHERE type = 'SHOW'
  AND imdb_score IS NOT NULL
  AND imdb_votes >= 1000 -- Added filter to show bottom-rated but still somewhat popular titles
ORDER BY imdb_score ASC
LIMIT 10;

-- Find the top 10 most popular titles (TMDB Popularity)
SELECT title,
       type,
       tmdb_popularity
FROM shows_movies.titles
WHERE tmdb_popularity IS NOT NULL
ORDER BY tmdb_popularity DESC
LIMIT 10;


--                            AGGREGATE ANALYSIS                       

-- What were the average IMDB and TMDB scores for shows and movies? 
SELECT type, 
       ROUND(AVG(imdb_score),2) AS avg_imdb_score,
       ROUND(AVG(tmdb_score),2) as avg_tmdb_score
FROM shows_movies.titles
WHERE imdb_score IS NOT NULL -- Exclude titles without a score from the average calculation
GROUP BY type; 

-- Count of titles by age certification
SELECT age_certification,
       COUNT(id) AS titles_count
FROM shows_movies.titles
WHERE age_certification IS NOT NULL
GROUP BY age_certification
ORDER BY titles_count DESC;

-- Count of movies and shows in each decade
SELECT (FLOOR(release_year / 10) * 10) AS decade_start,
       (FLOOR(release_year / 10) * 10) + 9 AS decade_end,
	   COUNT(*) AS titles_count
FROM shows_movies.titles
WHERE release_year IS NOT NULL
GROUP BY decade_start, decade_end
ORDER BY decade_start DESC;

-- Calculate the average runtime for Movies and Shows
SELECT type,
       ROUND(AVG(runtime), 2) AS average_runtime_minutes
FROM shows_movies.titles
WHERE type IN ('MOVIE', 'SHOW')
  AND runtime IS NOT NULL
GROUP BY type;

-- Find the count of titles by the main production country (assuming first country in the list)
SELECT SUBSTRING(production_countries FROM '[^'']+')::TEXT AS main_country,
       COUNT(id) AS titles_count
FROM shows_movies.titles
WHERE production_countries IS NOT NULL 
  AND production_countries <> '[]' -- Exclude empty country lists
GROUP BY main_country
ORDER BY titles_count DESC
LIMIT 10;


--                         CREDITS/PEOPLE ANALYSIS                   

-- What were the top 10 directors according to the number of titles? 
SELECT c.name, 
       COUNT(t.id) AS num_titles
FROM shows_movies.credits AS c
JOIN shows_movies.titles AS t 
ON c.id = t.id
WHERE c.role = 'DIRECTOR' -- Corrected case to match dataset: 'DIRECTOR'
GROUP BY c.name
ORDER BY num_titles DESC
LIMIT 10;

-- Actors who have starred in the most highly rated movies or shows (Top 10)
SELECT c.name AS actor, 
       COUNT(DISTINCT t.id) AS num_highly_rated_titles
FROM shows_movies.credits AS c
JOIN shows_movies.titles AS t 
ON c.id = t.id
WHERE c.role = 'ACTOR' -- Corrected case to match dataset: 'ACTOR'
  AND t.type IN ('MOVIE', 'SHOW') -- Corrected case to match dataset: 'MOVIE', 'SHOW'
  AND t.imdb_score > 8.0
  AND t.tmdb_score > 8.0
GROUP BY c.name
ORDER BY num_highly_rated_titles DESC
LIMIT 10;

-- Which actors played a specific, named character in multiple movies or TV shows? 
SELECT c.name AS actor_name, 
       c.character, 
       COUNT(DISTINCT t.id) AS num_titles
FROM shows_movies.credits AS c
JOIN shows_movies.titles AS t 
ON c.id = t.id
WHERE c.role = 'ACTOR'
  AND c.character IS NOT NULL
  AND c.character <> ''
  AND c.character NOT LIKE '%(uncredited)%' -- Exclude uncredited roles and empty characters
GROUP BY c.name, c.character
HAVING COUNT(DISTINCT t.id) > 1
ORDER BY num_titles DESC;