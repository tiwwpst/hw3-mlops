ATTACH MATERIALIZED VIEW _ UUID 'f3edc99f-2a56-43f9-91eb-85ca98240e95' TO default.teta_ml_data
(
    `transaction_id` String,
    `state` String,
    `category` String,
    `transaction_amount` Decimal(9, 2),
    `transaction_date` Date,
    `customer_id` String
) AS
SELECT
    transaction_id,
    state,
    category,
    transaction_amount,
    transaction_date,
    customer_id
FROM default.teta_ml_data_kafka
