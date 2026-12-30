with source as (
    select * from {{ source('airbyte_raw', 'pokemon') }}
),

renamed as (
    select
        cast(id as bigint) as pokemon_id,
        lower(trim(name)) as pokemon_name,
        cast("order" as bigint) as pokemon_order,
        cast(is_default as boolean) as is_default,
        cast(height as bigint) as height_dm,
        cast(weight as bigint) as weight_hg,
        cast(base_experience as bigint) as base_experience,
        types as types_json,
        abilities as abilities_json,
        stats as stats_json,
        _airbyte_raw_id as airbyte_raw_id,
        cast(_airbyte_extracted_at as timestamp) as extracted_at
    from source
)

select * from renamed
