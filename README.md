# SQL-Project-3_Spotify

## SQL-Project-3_Spotify

![SQL](https://img.shields.io/badge/Language-SQL-blue?logo=sqlite)
![MySQL](https://img.shields.io/badge/Database-MySQL-orange?logo=mysql)
![Beginner Friendly](https://img.shields.io/badge/Level-Beginner-green)
![Project Type](https://img.shields.io/badge/Project-Data%20Analysis-yellow)

Based on the SQL file, here's a brief description for a GitHub repository that would house this project:

# Spotify Data Analysis with SQL

This repository contains SQL scripts for **exploratory data analysis (EDA)** on a dataset of Spotify tracks, focusing on various audio features, streaming metrics, and YouTube statistics.

---

## Project Overview

The project uses SQL to query and analyze a `spotify` table, performing a variety of analyses across three difficulty levels: **Easy**, **Medium**, and **Advanced**.

### Key Analyses & Features

* **Data Cleaning:** Includes an initial step to clean the data by removing tracks with a duration of 0 minutes.
  
* **Fundamental Queries:** Basic aggregation and filtering to retrieve track and album information, total streams, and artist track counts.
  
* **Feature Analysis:** Calculates metrics such as:
    * Average **danceability** per album.
    * Identifying tracks with the highest **energy** and **liveness** scores.
    * Calculating the difference between the highest and lowest **energy** values per album using a **Common Table Expression (CTE)**.
      
* **Streaming & Video Metrics:** Analysis of **views**, **likes**, and **comments**, including:
    * Listing tracks with over 1 billion streams.
    * Comparing total streams on Spotify versus YouTube.
    * Finding the top 3 most-viewed tracks for each artist using **Window Functions** (`DENSE_RANK()`).

---
```sql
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
```

## 13 Practical Questions

---

### Basic Level

1. Retrieve the names of all tracks that have more than 1 billion streams?
2. List all albums along with their respective artists?
3. Get the total number of comments for tracks where licensed = TRUE?
4. Find all tracks that belong to the album type single?
5. Count the total number of tracks by each artist?

---


Q1 Retrieve the names of all tracks that have more than 1 billion streams?
```sql
SELECT * FROM SPOTIFY
WHERE stream >= 1000000000;
```


Q2. List all albums along with their respective artists?
```sql
SELECT  DISTINCT album, artist 
FROM SPOTIFY
ORDER BY 1;
```


Q3. Get the total number of comments for tracks where licensed = TRUE?
```sql
SELECT SUM(comments) FROM SPOTIFY
WHERE licensed = TRUE;
```


Q4. Find all tracks that belong to the album type single?
```sql
SELECT * FROM SPOTIFY
WHERE album_type = 'single';
```


Q5. Count the total number of tracks by each artist?
```sql
SELECT ARTIST, COUNT(TRACK)
FROM SPOTIFY
GROUP BY ARTIST;
```


---

### Medium Level

1. Calculate the average danceability of tracks in each album?
2. Find the top 5 tracks with the highest energy values?
3. List all tracks along with their views and likes where official_video = TRUE?
4. For each album, calculate the total views of all associated tracks?
5. Retrieve the track names that have been streamed on Spotify more than YouTube?

---


Q1. Calculate the average danceability of tracks in each album?
```sql
SELECT ALBUM,
		AVG(danceability)*100 
		FROM SPOTIFY
	GROUP BY 1
	ORDER BY 2 DESC;
```


Q2. Find the top 5 tracks with the highest energy values?
```sql
SELECT TRACK,
	   MAX(ENERGY)
FROM SPOTIFY
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;
```


Q3. List all tracks along with their views and likes where official_video = TRUE?
```sql
SELECT track, 
		SUM(views) AS VIEWS, 
		SUM(likes) AS LIKES
FROM SPOTIFY
WHERE official_video = 'TRUE'
GROUP BY 1
ORDER BY 2 DESC;
```


Q4. For each album, calculate the total views of all associated tracks?
```sql
SELECT ALBUM,
	   track,
	   SUM(VIEWS) AS VIEWS
FROM SPOTIFY
GROUP BY 1, 2
ORDER BY 3 DESC;
```


5. Retrieve the track names that have been streamed on Spotify more than YouTube?
```sql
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
```



---

### Advance Level

---

1. Find the top 3 most-viewed tracks for each artist using window functions.
2. Write a query to find tracks where the liveness score is above the average.
3. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.



Q1. Find the top 3 most-viewed tracks for each artist using window functions?
```sql 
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
```


Q2. Write a query to find tracks where the liveness score is above the average?
```sql
SELECT TRACK, ARTIST, LIVENESS
FROM SPOTIFY
WHERE LIVENESS > (SELECT AVG(LIVENESS) FROM SPOTIFY);
```


Q3. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album?
```sql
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
```

---

## 🚀 Usage

1. Open MySQL or your preferred SQL environment.
2. Run the script `Retail_Sales - SQL (Beginner).sql`.
3. Explore and modify queries to practice or adapt them for other datasets.

---

## 📖 License

This project is for learning and practice purposes. Feel free to fork and modify it for your own SQL journey.










