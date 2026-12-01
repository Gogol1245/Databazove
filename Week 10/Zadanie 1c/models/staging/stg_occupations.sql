select
    trim(id)::integer as occupation_id,
    trim(name) as occupation
from {{ source('bronze', 'occupations') }}
