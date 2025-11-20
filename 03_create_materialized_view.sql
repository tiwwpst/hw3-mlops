CREATE MATERIALIZED VIEW IF NOT EXISTS teta_ml_data_mv TO teta_ml_data AS
SELECT 
    transaction_id,
    state,
    category,
    transaction_amount,
    transaction_date,
    customer_id
FROM teta_ml_data_kafka;