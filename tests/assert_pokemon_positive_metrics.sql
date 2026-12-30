-- Singular Data Test 1 (PokeAPI):
-- Verifica que todo Pokémon tenga métricas físicas/experiencia positivas
-- y que total_base_stats coincida exactamente con la suma de las 6 estadísticas base.
-- Debe retornar 0 filas para aprobar.

select
    pokemon_id,
    pokemon_name,
    height_m,
    weight_kg,
    base_experience,
    total_base_stats
from {{ ref('obt_pokemon_complete') }}
where height_m <= 0
   or weight_kg <= 0
   or base_experience <= 0
   or total_base_stats != (hp + attack + defense + special_attack + special_defense + speed)
