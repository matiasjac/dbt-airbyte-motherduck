-- Singular Data Test 2 (Iris):
-- Verifica que todas las dimensiones florales sean estrictamente positivas
-- y que el cálculo derivado de petal_area_cm2 sea consistente con largo * ancho.
-- Debe retornar 0 filas para aprobar.

select
    iris_record_id,
    species,
    sepal_length_cm,
    sepal_width_cm,
    petal_length_cm,
    petal_width_cm,
    petal_area_cm2
from {{ ref('obt_iris_enriched') }}
where sepal_length_cm <= 0
   or sepal_width_cm <= 0
   or petal_length_cm <= 0
   or petal_width_cm <= 0
   or abs(petal_area_cm2 - round(petal_length_cm * petal_width_cm, 2)) > 0.01
