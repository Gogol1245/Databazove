select
    trim(id)::integer as age_group_id,
    trim(name) as age_group
from {{ source('bronze', 'age_group') }}
