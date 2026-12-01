select
    u.age_group,
    count(*) as rating_count,
    round(avg(r.rating), 2) as avg_rating,
    count(distinct r.user_id) as active_users
from {{ ref('fact_rating') }} as r
inner join {{ ref('dim_user') }} as u
    on u.user_id = r.user_id
group by
    u.age_group
