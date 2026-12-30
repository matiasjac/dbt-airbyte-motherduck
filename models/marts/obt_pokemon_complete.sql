with pokemon as (
    select * from {{ ref('int_pokemon_enriched') }}
)

select
    pokemon_id,
    pokemon_name,
    pokemon_order,
    is_default,
    height_m,
    weight_kg,
    case
        when height_m > 0 then round(weight_kg / (height_m * height_m), 2)
        else null
    end as bmi_index,
    base_experience,
    primary_type,
    secondary_type,
    type_count,
    primary_ability,
    secondary_or_hidden_ability,
    hp,
    attack,
    defense,
    special_attack,
    special_defense,
    speed,
    total_base_stats,
    case
        when total_base_stats >= 500 then 'Elite'
        when total_base_stats >= 350 then 'Strong'
        else 'Starter'
    end as power_tier,
    extracted_at
from pokemon
