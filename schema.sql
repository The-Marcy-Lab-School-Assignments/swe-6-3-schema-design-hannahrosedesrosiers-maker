-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [A. Music Streaming App]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c music_streaming_db;


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE artists (
    artisit_id SERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);

CREATE TABLE songs (
    artisit_id INT 
    song_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
);

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    user_id INT 
);

CREATE TABLE playlist_songs (
    playlist_id INT
    song_id INT

);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO users (username, email)
VALUES ('hannahd','hannahd@gmail.com'),
('random321','rand321@gmail.com'),
('music101','music102@gmail.com');

INSERT INTO artists (name)
VALUES ('girlsweetvoiced'),
('Miles Canton'),
('Mariah Carey'),
('Alvin and the Chipmunks');

INSERT INTO songs (title, artisit_id)
VALUES ('Tonight',1),
('Dont Hate Me',2),
('Anytime you need a Friend',3),
('How We Roll',4)

INSERT INTO playlists (name, user_id)
VALUES ('random',1),
('cool',2),
('wow',3);

INSERT INTO playlists_songs (playlist_id, song_id)
VALUES ('1',1),
('1',2),
('2',3),
('2',1),
('3',2),
('3',3);


