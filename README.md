# Proyecto dbt — Integración de Datos (MIA 03 · FP-UNA)

**Alumno:** Matías Jacquet  
**Módulo:** Integración de Datos (Clases 5 y 6 — Transformación, Testing y Documentación con dbt)  
**Stack:** Airbyte → MotherDuck (DuckDB) → dbt Core (`dbt-duckdb`) + `dbt-expectations`

## Estructura del Proyecto

```text
dbt_airbyte_motherduck/
├── dbt_project.yml
├── packages.yml                     # Dependencia metaplane/dbt_expectations (v0.10.9)
├── profiles.yml.example
├── requirements.txt
├── docs/
│   ├── dag_dbt.png                  # Captura del DAG (Clase 5)
│   ├── dag_dbt_docs.png             # Captura del DAG con documentación generada (Clase 6)
│   └── dbt_build_result.png         # Evidencia de ejecución exitosa de dbt build
├── models/
│   ├── staging/
│   │   ├── _sources.yml             # Definición y documentación de tablas crudas
│   │   ├── _stg_models.yml          # Documentación y tests genéricos de staging
│   │   ├── stg_pokeapi__pokemon.sql
│   │   └── stg_file__iris.sql
│   ├── intermediate/
│   │   ├── _int_models.yml          # Documentación, relationships y tests de intermediate
│   │   └── int_pokemon_enriched.sql
│   └── marts/
│       ├── _marts_models.yml        # Documentación, generic tests y dbt-expectations
│       ├── obt_pokemon_complete.sql
│       └── obt_iris_enriched.sql
└── tests/
    ├── assert_pokemon_positive_metrics.sql
    └── assert_iris_valid_measurements.sql
```

## Arquitectura por Capas

1. **Staging (`view`):** Limpieza básica, renombrado a `snake_case`, casteo de tipos (`DECIMAL(38,9)` a `DECIMAL(5,2)` en Iris) y descarte de columnas técnicas/multimedia en PokeAPI.
2. **Intermediate (`view`):** Desanidado de arrays JSON (`types`, `abilities`, `stats`) mediante funciones JSON nativas de DuckDB y conversión de unidades (`height_m`, `weight_kg`).
3. **Marts (`table`):** Modelos finales One Big Table (`obt_pokemon_complete` y `obt_iris_enriched`) con métricas derivadas listas para dashboards.

## Cobertura de Calidad de Datos (Clase 6)

* **Generic Data Tests (20+ tests):** `unique`, `not_null`, `accepted_values` y `relationships` validando claves primarias, dominios de negocio e integridad referencial entre capas (`staging` → `intermediate` → `marts`).
* **dbt-expectations (5 tests avanzados):**
  * `expect_table_row_count_to_be_between` en `obt_pokemon_complete` (1–2000) y `obt_iris_enriched` (100–500).
  * `expect_column_values_to_be_between` en `obt_pokemon_complete.total_base_stats` (100–800) y `obt_iris_enriched.sepal_length_cm` (4.0–8.5).
  * `expect_column_pair_values_A_to_be_greater_than_B` en `obt_iris_enriched` (`sepal_length_cm > petal_width_cm`).
* **Singular Data Tests (2 reglas de negocio):**
  * `tests/assert_pokemon_positive_metrics.sql`: verifica métricas físicas positivas y consistencia exacta de `total_base_stats`.
  * `tests/assert_iris_valid_measurements.sql`: verifica mediciones florales positivas y consistencia del cálculo `petal_area_cm2`.

## Ejecución Local

```powershell
# 1. Activar entorno virtual de Python
.\dbt-env\Scripts\Activate.ps1

# 2. Instalar paquetes de dbt (metaplane/dbt_expectations)
dbt deps

# 3. Configurar token de MotherDuck en la sesión actual
$env:MOTHERDUCK_TOKEN="TU_TOKEN_AQUI"

# 4. Ejecutar modelos y todos los tests en orden DAG
dbt build

# 5. Generar y visualizar documentación + DAG
dbt docs generate
dbt docs serve
```

## Linaje de Datos y Documentación (DAG)

![DAG con documentación generada por dbt docs](docs/dag_dbt_docs.png)

## Resultado de `dbt build`

![Resultado exitoso de dbt build](docs/dbt_build_result.png)
