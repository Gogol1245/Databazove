with rating_dates as (
    select distinct
        rated_at::date as full_date,
        rated_at::date::timestamp as rated_at
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)

select
    to_char(full_date, 'YYYYMMDD')::integer as date_id,
    full_date,
    rated_at,
    extract(year from full_date)::integer as year,
    extract(quarter from full_date)::integer as quarter,
    extract(month from full_date)::integer as month,
    extract(day from full_date)::integer as day,
    extract(isodow from full_date)::integer as day_of_week
from rating_dates
