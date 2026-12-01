select
    trim(id)::integer as user_id,
    trim(age)::integer as age,
    upper(trim(gender)) as gender,
    trim(occupation_id)::integer as occupation_id,
    trim(zip_code) as zip_code
from {{ source('bronze', 'users') }}
