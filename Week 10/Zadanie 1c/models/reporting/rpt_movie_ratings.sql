select
    m.movie_id,
    m.title,
    m.release_year,
    count(*) as rating_count,
    round(avg(r.rating), 2) as rating_average
from {{ ref('fact_rating') }} as r
inner join {{ ref('dim_movie') }} as m
    on m.movie_id = r.movie_id
group by
    m.movie_id,
    m.title,
    m.release_year
