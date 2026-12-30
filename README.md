# Proyecto dbt — Integración de Datos (MIA 03 · FP-UNA)

**Alumno:** Matías Jacquet  
**Módulo:** Integración de Datos (Clase 5 — Transformación con dbt)  
**Stack:** Airbyte → MotherDuck (DuckDB) → dbt Core (`dbt-duckdb`)

## Estructura del Proyecto

```text
dbt_airbyte_motherduck/
├── dbt_project.yml
├── profiles.yml.example
├── requirements.txt
├── docs/
│   └── dag_dbt.png                # Captura del DAG generado por dbt docs
└── models/
    ├── staging/
    │   ├── _sources.yml           # Definición de tablas crudas (airbyte_curso.main)
    │   ├── _stg_models.yml
    │   ├── stg_pokeapi__pokemon.sql
    │   └── stg_file__iris.sql
    ├── intermediate/
    │   ├── _int_models.yml
    │   └── int_pokemon_enriched.sql
    └── marts/
        ├── _marts_models.yml
        ├── obt_pokemon_complete.sql
        └── obt_iris_enriched.sql
```

## Arquitectura por Capas

1. **Staging (`view`):** Limpieza básica, renombrado a `snake_case`, casteo de tipos (`DECIMAL(38,9)` a `DECIMAL(5,2)` en Iris) y descarte de columnas técnicas/multimedia en PokeAPI.
2. **Intermediate (`view`):** Desanidado de arrays JSON (`types`, `abilities`, `stats`) mediante funciones JSON nativas de DuckDB y conversión de unidades (`height_m`, `weight_kg`).
3. **Marts (`table`):** Modelos finales One Big Table (`obt_pokemon_complete` y `obt_iris_enriched`) con métricas derivadas listas para dashboards.

## Ejecución Local

```powershell
# 1. Crear y activar entorno virtual de Python
python -m venv dbt-env
.\dbt-env\Scripts\Activate.ps1

# 2. Instalar dependencias
pip install -r requirements.txt

# 3. Configurar token de MotherDuck en la sesión actual
$env:MOTHERDUCK_TOKEN="TU_TOKEN_AQUI"

# 4. Verificar conexión y ejecutar modelos
dbt debug
dbt run
dbt test

# 5. Generar y visualizar documentación + DAG
dbt docs generate
dbt docs serve
```

## Linaje de Datos (DAG)

![DAG generado por dbt docs](docs/dag_dbt.png)
