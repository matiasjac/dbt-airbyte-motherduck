with iris as (
    select * from {{ ref('stg_file__iris') }}
)

select
    iris_record_id,
    species,
    sepal_length_cm,
    sepal_width_cm,
    petal_length_cm,
    petal_width_cm,
    round(sepal_length_cm * sepal_width_cm, 2) as sepal_area_cm2,
    round(petal_length_cm * petal_width_cm, 2) as petal_area_cm2,
    case
        when petal_width_cm > 0 then round(petal_length_cm / petal_width_cm, 2)
        else null
    end as petal_ratio,
    case
        when (petal_length_cm * petal_width_cm) >= 10 then 'Large'
        when (petal_length_cm * petal_width_cm) >= 3 then 'Medium'
        else 'Small'
    end as size_category,
    extracted_date,
    extracted_at
from iris
