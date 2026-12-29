SELECT *
FROM {{ ref('silver_customers') }}
WHERE customer_id IS NULL
   OR customer_unique_id IS NULL
   OR customer_state IS NULL
   OR customer_state NOT IN (
       'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF',
       'ES', 'GO', 'MA', 'MT', 'MS', 'MG', 'PA',
       'PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS',
       'RO', 'RR', 'SC', 'SP', 'SE', 'TO'
   )
   OR (
       SELECT COUNT(customer_id) - COUNT(DISTINCT customer_id)
       FROM {{ ref('silver_customers') }}
   ) > 0