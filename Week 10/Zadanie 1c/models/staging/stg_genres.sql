select
    trim(id)::integer as genre_id,
    trim(name) as genre
from {{ source('bronze', 'genres') }}
