select
    m.movie_id,
    m.title,
    m.release_year,
    coalesce(
        string_agg(distinct g.genre, ', ' order by g.genre),
        'unknown'
    ) as genres
from {{ ref('stg_movies') }} as m
left join {{ ref('stg_genres_movies') }} as gm
    on gm.movie_id = m.movie_id
left join {{ ref('stg_genres') }} as g
    on g.genre_id = gm.genre_id
group by
    m.movie_id,
    m.title,
    m.release_year
