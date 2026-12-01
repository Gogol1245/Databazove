{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['movie_id']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

select
    r.rating_id,
    du.user_id,
    dm.movie_id,
    to_char(r.rated_at, 'YYYYMMDD')::integer as date_id,
    to_char(r.rated_at, 'HH24MISS')::integer as time_id,
    r.rating,
    count(*) over (partition by r.movie_id)::integer as rating_count,
    (r.rating / 5 * 100)::integer as rating_percentage
from {{ ref('stg_ratings') }} as r
inner join {{ ref('dim_user') }} as du
    on du.user_id = r.user_id
inner join {{ ref('dim_movie') }} as dm
    on dm.movie_id = r.movie_id
