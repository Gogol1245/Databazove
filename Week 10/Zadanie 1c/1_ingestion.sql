CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.users (
    id text,
    age text,
    gender text,
    occupation_id text,
    zip_code text
);

CREATE TABLE IF NOT EXISTS bronze.movies (
    id text,
    title text,
    release_year text
);

CREATE TABLE IF NOT EXISTS bronze.occupations (
    id text,
    name text
);

CREATE TABLE IF NOT EXISTS bronze.age_group (
    id text,
    name text
);

CREATE TABLE IF NOT EXISTS bronze.genres (
    id text,
    name text
);

CREATE TABLE IF NOT EXISTS bronze.genres_movies (
    id text,
    movie_id text,
    genre_id text
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    id text,
    user_id text,
    movie_id text,
    rating text,
    rated_at text
);

TRUNCATE TABLE
    bronze.users,
    bronze.movies,
    bronze.occupations,
    bronze.age_group,
    bronze.genres,
    bronze.genres_movies,
    bronze.ratings;

\copy bronze.users (id, age, gender, occupation_id, zip_code) FROM 'data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.movies (id, title, release_year) FROM 'data/movies.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.occupations (id, name) FROM 'data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.age_group (id, name) FROM 'data/age_group.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.genres (id, name) FROM 'data/genres.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.genres_movies (id, movie_id, genre_id) FROM 'data/genres_movies.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.ratings (id, user_id, movie_id, rating, rated_at) FROM 'data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
