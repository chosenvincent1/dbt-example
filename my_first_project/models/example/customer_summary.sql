-- This model calculates total orders and spending per customer

SELECT 
    customer_id,
    COUNT(order_id) as total_orders,
    SUM(order_amount) as total_spent,
    AVG(order_amount) as average_order_value,
    MAX(order_date) as last_order_date
FROM {{ ref('raw_orders') }}
GROUP BY customer_id