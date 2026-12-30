with source as (
    select * from {{ source('airbyte_raw', 'iris') }}
),

cleaned as (
    select
        _airbyte_raw_id as iris_record_id,
        lower(trim(species)) as species,
        cast(sepal_length as decimal(5, 2)) as sepal_length_cm,
        cast(sepal_width as decimal(5, 2)) as sepal_width_cm,
        cast(petal_length as decimal(5, 2)) as petal_length_cm,
        cast(petal_width as decimal(5, 2)) as petal_width_cm,
        cast(_airbyte_extracted_at as date) as extracted_date,
        cast(_airbyte_extracted_at as timestamp) as extracted_at
    from source
)

select * from cleaned
