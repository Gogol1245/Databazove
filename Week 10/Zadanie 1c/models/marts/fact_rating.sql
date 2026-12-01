with ratings as (
    select
        rating_id,
        user_id,
        movie_id,
        rating,
        rated_at,
        to_char(rated_at, 'YYYYMMDD')::integer as date_id,
        to_char(rated_at, 'HH24MISS')::integer as time_id,
        count(*) over (partition by movie_id) as movie_rating_count
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)

select
    r.rating_id,
    u.user_id,
    m.movie_id,
    d.date_id,
    t.time_id,
    r.rating,
    r.movie_rating_count,
    r.rating / 5.0 * 100 as rating_percentage
from ratings as r
inner join {{ ref('dim_user') }} as u
    on u.user_id = r.user_id
inner join {{ ref('dim_movie') }} as m
    on m.movie_id = r.movie_id
inner join {{ ref('dim_date') }} as d
    on d.date_id = r.date_id
inner join {{ ref('dim_time') }} as t
    on t.time_id = r.time_id
