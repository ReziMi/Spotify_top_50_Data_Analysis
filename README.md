# Top 50 World Songs Analysis

This project contains a dataset of top 50 world songs with detailed song, artist, and album information, along with advanced analysis queries using PostgreSQL.

## Dataset

The table `top_50_world` includes the following columns:

- **date**: Chart date
- **position**: Song chart position
- **song**: Song name
- **artist**: Artist name
- **popularity**: Popularity score
- **duration_ms**: Song duration in milliseconds
- **album_type**: Album type (single, album, ep)
- **total_tracks**: Total tracks in the album
- **release_date**: Song release date
- **is_explicit**: Whether the song has explicit content
- **album_cover_url**: URL to album cover image

## Database

- PostgreSQL is used for data storage and analysis.
- A staging table is used to clean and format data before final import.
- Dates in the CSV are in US format (`MM/DD/YYYY`) and are converted during import.

## SQL Queries

The project includes advanced PostgreSQL queries for analysis, including:

1. Top artists by number of songs
2. Songs with highest popularity
3. Average duration per album type
4. Explicit vs non-explicit song counts
5. Top songs per year
6. Distribution of album types
7. Yearly trends in popularity
8. Artists with highest average popularity

All queries are provided in `queries.sql` file and are ready-to-run.

## How to Run

1. Import `top_50_world.csv` into PostgreSQL staging table.
2. Execute data cleaning queries to populate `top_50_world`.
3. Run the queries in `queries.sql` to perform analysis.

## Tools

- PostgreSQL
- pgAdmin4
- SQL

## Insights

This project allows you to:

- Analyze song trends globally.
- Compare artist performance.
- Explore explicit content distribution.
- Understand album type impact on popularity.
- Extract insights for visualization or reporting.

