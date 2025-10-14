/* 1. Total songs, unique songs, and unique artists */
SELECT 
    COUNT(*) AS total_songs,
    COUNT(DISTINCT song) AS unique_songs,
    COUNT(DISTINCT artist) AS unique_artists
FROM top_50_world;

/* 2. Popularity stats (average, max, min) */
SELECT 
    ROUND(AVG(popularity), 2) AS avg_popularity,
    MAX(popularity) AS max_popularity,
    MIN(popularity) AS min_popularity
FROM top_50_world;

/* 3. Top 5 artists by number of songs (with rank) */
WITH artist_song_count AS (
    SELECT artist, COUNT(*) AS song_count
    FROM top_50_world
    GROUP BY artist
)
SELECT artist, song_count,
       RANK() OVER (ORDER BY song_count DESC) AS artist_rank
FROM artist_song_count
ORDER BY song_count DESC
LIMIT 5;

/* 4. Top 5 artists by average popularity */
WITH artist_popularity AS (
    SELECT artist, ROUND(AVG(popularity), 2) AS avg_popularity
    FROM top_50_world
    GROUP BY artist
)
SELECT artist, avg_popularity,
       DENSE_RANK() OVER (ORDER BY avg_popularity DESC) AS popularity_rank
FROM artist_popularity
ORDER BY avg_popularity DESC
LIMIT 5;

/* 5. Explicit vs Non-Explicit song distribution */
SELECT 
    CASE WHEN is_explicit THEN 'Explicit' ELSE 'Non-Explicit' END AS song_type,
    COUNT(*) AS song_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM top_50_world), 2) AS percentage
FROM top_50_world
GROUP BY song_type
ORDER BY song_count DESC;

/* 6. Album type distribution */
SELECT album_type,
       COUNT(*) AS song_count,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM top_50_world), 2) AS percentage
FROM top_50_world
GROUP BY album_type
ORDER BY song_count DESC;

/* 7. Yearly distribution of songs (trend analysis) */
WITH year_counts AS (
    SELECT EXTRACT(YEAR FROM release_date) AS release_year,
           COUNT(*) AS song_count
    FROM top_50_world
    GROUP BY release_year
)
SELECT release_year,
       song_count,
       ROUND(100.0 * song_count / SUM(song_count) OVER (), 2) AS percentage
FROM year_counts
ORDER BY release_year desc
Limit 5;

/* 8. Popularity quartiles using window function */
SELECT 
    song,
    artist,
    popularity,
    NTILE(4) OVER (ORDER BY popularity DESC) AS popularity_quartile
FROM top_50_world
ORDER BY popularity DESC;
