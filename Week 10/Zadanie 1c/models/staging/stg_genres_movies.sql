select
    trim(movie_id)::integer as movie_id,
    trim(genre_id)::integer as genre_id
from {{ source('bronze', 'genres_movies') }}
