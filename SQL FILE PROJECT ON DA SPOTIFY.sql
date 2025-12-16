create database spotify;
use spotify;


CREATE TABLE spotify_data (
    track_id VARCHAR(50),
    track_name VARCHAR(200),
    artists TEXT,
    primary_artist VARCHAR(200),
    album_name TEXT,
    popularity INT,
    duration_ms INT,
    duration_min FLOAT,
    explicit INT,
    danceability FLOAT,
    energy FLOAT,
    music_key INT,
    loudness FLOAT,
    mode INT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    time_signature INT,
    track_genre VARCHAR(100)
);

LOAD DATA LOCAL INFILE 'D:\Bhargava_jobs realated\spo_cleaned.csv'
INTO TABLE spotify_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SET GLOBAL local_infile = 1;
