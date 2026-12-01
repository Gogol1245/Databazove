select
    u.user_id,
    u.gender,
    u.zip_code,
    coalesce(a.age_group, 'unknown') as age_group,
    coalesce(o.occupation, 'unknown') as occupation
from {{ ref('stg_users') }} as u
left join {{ ref('stg_age_group') }} as a
    on a.age_group_id = u.age
left join {{ ref('stg_occupations') }} as o
    on o.occupation_id = u.occupation_id
