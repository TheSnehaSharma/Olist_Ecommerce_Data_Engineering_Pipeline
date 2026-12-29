SELECT *
FROM {{ ref('silver_order_payments') }} op
WHERE order_id IS NULL
   OR payment_sequential < 0
   OR payment_value < 0
   OR payment_installments < 0
   OR payment_type IS NULL
   OR payment_type NOT IN (
       'credit_card', 'boleto', 'voucher',
       'debit_card', 'not_defined'
   )