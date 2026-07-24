-- schema.sql
-- Scenario chosen: A. Music Streaming App

\c music_streaming_db;

DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);

CREATE TABLE songs (
    song_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    artist_id INT NOT NULL REFERENCES artists(artist_id)
);

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    user_id INT NOT NULL REFERENCES users(user_id)
);

CREATE TABLE playlist_songs (
    playlist_song_id SERIAL PRIMARY KEY,
    playlist_id INT NOT NULL REFERENCES playlists(playlist_id),
    song_id INT NOT NULL REFERENCES songs(song_id),
    UNIQUE (playlist_id, song_id)
);

INSERT INTO users (username, email)
VALUES
    ('hannahd', 'hannahd@gmail.com'),
    ('random321', 'rand321@gmail.com'),
    ('music101', 'music101@gmail.com');

INSERT INTO artists (name)
VALUES
    ('Girlsweetvoiced'),
    ('Miles Canton'),
    ('Mariah Carey'),
    ('Alvin and the Chipmunks');

INSERT INTO songs (title, artist_id)
VALUES
    ('Tonight', 1),
    ('Dont Hate Me', 2),
    ('Anytime You Need a Friend', 3),
    ('How We Roll', 4);

INSERT INTO playlists (name, user_id)
VALUES
    ('Random', 1),
    ('Cool', 2),
    ('Wow', 3);

INSERT INTO playlist_songs (playlist_id, song_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (2, 1),
    (3, 2),
    (3, 3);
