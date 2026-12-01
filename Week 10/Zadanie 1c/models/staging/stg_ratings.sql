select
    trim(id)::integer as rating_id,
    trim(user_id)::integer as user_id,
    trim(movie_id)::integer as movie_id,
    trim(rating)::numeric(2, 1) as rating,
    nullif(trim(rated_at), '')::timestamp as rated_at
from {{ source('bronze', 'ratings') }}
