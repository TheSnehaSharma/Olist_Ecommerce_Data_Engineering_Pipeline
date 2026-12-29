SELECT *
FROM {{ ref('silver_sellers') }}
WHERE seller_id IS NULL
   OR seller_state IS NULL
   OR seller_state NOT IN (
       'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF',
       'ES', 'GO', 'MA', 'MT', 'MS', 'MG', 'PA',
       'PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS',
       'RO', 'RR', 'SC', 'SP', 'SE', 'TO'
   )
   OR (
       SELECT COUNT(seller_id) - COUNT(DISTINCT seller_id)
       FROM {{ ref('silver_sellers') }}
   ) > 0