select
    date_trunc('month', d.rated_at) as rating_month,
    count(*) as rating_count,
    round(avg(r.rating), 2) as avg_rating,
    count(distinct r.user_id) as active_users
from {{ ref('fact_rating') }} as r
inner join {{ ref('dim_date') }} as d
    on d.date_id = r.date_id
group by
    date_trunc('month', d.rated_at)
