USE DATABASE SPOTIFY;

-- CREATE TABLE

DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views BIGINT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_playedon VARCHAR(50)
);

SELECT * FROM SPOTIFY;

SELECT COUNT(DISTINCT ARTIST) FROM SPOTIFY;
SELECT COUNT(DISTINCT ALBUM) FROM SPOTIFY;
SELECT DISTINCT album_type FROM SPOTIFY;

SELECT MAX(DURATION_MIN) FROM SPOTIFY;
SELECT MIN(DURATION_MIN) FROM SPOTIFY;

SELECT * FROM SPOTIFY
WHERE DURATION_MIN = 0;


DELETE FROM SPOTIFY
WHERE DURATION_MIN = 0;


-- -----------------------------
-- DATA ANALYSIS (EASY LEVEL)
-- -----------------------------


-- 1. Retrieve the names of all tracks that have more than 1 billion streams?
-- 2. List all albums along with their respective artists?
-- 3. Get the total number of comments for tracks where licensed = TRUE?
-- 4. Find all tracks that belong to the album type single?
-- 5. Count the total number of tracks by each artist?


-- Q1 Retrieve the names of all tracks that have more than 1 billion streams?
--
SELECT * FROM SPOTIFY
WHERE stream >= 1000000000;


-- Q2. List all albums along with their respective artists?
--
SELECT  DISTINCT album, artist 
FROM SPOTIFY
ORDER BY 1;


-- Q3. Get the total number of comments for tracks where licensed = TRUE?
--
SELECT SUM(comments) FROM SPOTIFY
WHERE licensed = TRUE;


-- Q4. Find all tracks that belong to the album type single?
--
SELECT * FROM SPOTIFY
WHERE album_type = 'single';


-- Q5. Count the total number of tracks by each artist?
--
SELECT ARTIST, COUNT(TRACK)
FROM SPOTIFY
GROUP BY ARTIST;



-- -----------------------------
-- DATA ANALYSIS (MEDIUM LEVEL)
-- -----------------------------


-- 1. Calculate the average danceability of tracks in each album?
-- 2. Find the top 5 tracks with the highest energy values?
-- 3. List all tracks along with their views and likes where official_video = TRUE?
-- 4. For each album, calculate the total views of all associated tracks?
-- 5. Retrieve the track names that have been streamed on Spotify more than YouTube?



-- Q1. Calculate the average danceability of tracks in each album?
--
SELECT ALBUM,
		AVG(danceability)*100 
		FROM SPOTIFY
	GROUP BY 1
	ORDER BY 2 DESC;


-- Q2. Find the top 5 tracks with the highest energy values?
--
SELECT TRACK,
	   MAX(ENERGY)
FROM SPOTIFY
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;


-- Q3. List all tracks along with their views and likes where official_video = TRUE?
--
SELECT track, 
		SUM(views) AS VIEWS, 
		SUM(likes) AS LIKES
FROM SPOTIFY
WHERE official_video = 'TRUE'
GROUP BY 1
ORDER BY 2 DESC;



-- Q4. For each album, calculate the total views of all associated tracks?
--
SELECT ALBUM,
	   track,
	   SUM(VIEWS) AS VIEWS
FROM SPOTIFY
GROUP BY 1, 2
ORDER BY 3 DESC;



-- 5. Retrieve the track names that have been streamed on Spotify more than YouTube?
--
select * from 
(select 
	track,
	coalesce (sum(case when most_playedon = 'Youtube' then stream end), 0) as playtime_yt,
	coalesce (sum(case when most_playedon = 'Spotify' then stream end), 0) as playtime_spotify
from spotify
group by 1) as t1
where 
	playtime_yt < playtime_spotify
	and
	playtime_yt <> 0;




-- -----------------------------
-- DATA ANALYSIS (ADVANCE LEVEL)
-- -----------------------------


-- 1. Find the top 3 most-viewed tracks for each artist using window functions.
-- 2. Write a query to find tracks where the liveness score is above the average.
-- 3. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.



-- Q1. Find the top 3 most-viewed tracks for each artist using window functions?
-- 
with ranking_artist
as
(select artist,
	track,
	sum(views) as total_viewd,
	dense_rank() over(partition by artist order by sum(views) DESC) as rank
from spotify
group by 1, 2
order by 1, 3 desc
)
SELECT * FROM ranking_artist
where rank <= 3;



-- Q2. Write a query to find tracks where the liveness score is above the average?
--
SELECT TRACK, ARTIST, LIVENESS
FROM SPOTIFY
WHERE LIVENESS > (SELECT AVG(LIVENESS) FROM SPOTIFY);



-- Q3. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album?
--
WITH CTE
AS
(SELECT ALBUM,
		MAX(ENERGY) AS HIGHEST_ENERGY,
		MIN(ENERGY) AS LOWEST_ENERGY
FROM SPOTIFY
GROUP BY 1)
SELECT ALBUM,
		HIGHEST_ENERGY - LOWEST_ENERGY AS ENERGY_DIFF
FROM CTE
ORDER BY 2 DESC;
















