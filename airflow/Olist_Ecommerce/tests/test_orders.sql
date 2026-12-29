SELECT *
FROM {{ ref('silver_orders') }} o
WHERE order_id IS NULL
   OR customer_id IS NULL
   OR order_status IS NULL
   OR order_status NOT IN (
       'Delivered', 'Shipped', 'Canceled', 'Unavailable',
       'Invoiced', 'Processing', 'Created', 'Approved'
   )
   OR order_approved_at < order_purchase_timestamp
   OR order_delivered_carrier_date < order_purchase_timestamp
   OR order_delivered_carrier_date < order_approved_at
   OR order_delivered_customer_date < order_purchase_timestamp
   OR order_delivered_customer_date < order_delivered_carrier_date
   OR order_estimated_delivery_date < order_purchase_timestamp
   OR (
       SELECT COUNT(order_id) - COUNT(DISTINCT order_id)
       FROM {{ ref('silver_orders') }}
   ) > 0