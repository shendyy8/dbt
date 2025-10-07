SELECT
  id AS payment_id,
  orderId AS order_id,
  paymentmethod AS payment_method,
  status,
  amount/100 AS amount,
  created AS created_at,
  _batched_at AS batched_at 
FROM {{ source('stripe', 'payment') }}