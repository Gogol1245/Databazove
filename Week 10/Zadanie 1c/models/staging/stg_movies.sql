select
    trim(id)::integer as movie_id,
    trim(title) as title,
    nullif(trim(release_year), '')::integer as release_year
from {{ source('bronze', 'movies') }}
