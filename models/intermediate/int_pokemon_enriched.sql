with stg_pokemon as (
    select * from {{ ref('stg_pokeapi__pokemon') }}
),

parsed as (
    select
        pokemon_id,
        pokemon_name,
        pokemon_order,
        is_default,
        round(height_dm / 10.0, 2) as height_m,
        round(weight_hg / 10.0, 2) as weight_kg,
        base_experience,
        json_extract_string(types_json, '$[0].type.name') as primary_type,
        json_extract_string(types_json, '$[1].type.name') as secondary_type,
        cast(json_array_length(types_json) as integer) as type_count,
        json_extract_string(abilities_json, '$[0].ability.name') as primary_ability,
        json_extract_string(abilities_json, '$[1].ability.name') as secondary_or_hidden_ability,
        cast(json_extract(stats_json, '$[0].base_stat') as integer) as hp,
        cast(json_extract(stats_json, '$[1].base_stat') as integer) as attack,
        cast(json_extract(stats_json, '$[2].base_stat') as integer) as defense,
        cast(json_extract(stats_json, '$[3].base_stat') as integer) as special_attack,
        cast(json_extract(stats_json, '$[4].base_stat') as integer) as special_defense,
        cast(json_extract(stats_json, '$[5].base_stat') as integer) as speed,
        extracted_at
    from stg_pokemon
)

select
    *,
    (hp + attack + defense + special_attack + special_defense + speed) as total_base_stats
from parsed
