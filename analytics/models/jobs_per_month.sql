SELECT
    DATE_TRUNC('month', search_date) AS month, -- Agrupa todas las fechas del mismo mes en su inicio
    search_term AS role,                      -- Renombra el término de búsqueda a "role"
    COUNT(*) AS postings                      -- Cuenta el total de ofertas de empleo
FROM {{ ref('job_postings') }}                -- Lee el modelo/tabla job_postings gestionado por dbt
GROUP BY month, role                          -- Agrupa por mes truncado y rol
ORDER BY month, role                          -- Ordena cronológicamente y alfabéticamente por rol