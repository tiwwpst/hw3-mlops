CREATE TABLE IF NOT EXISTS teta_ml_data_kafka (
    transaction_id String,
    state String,
    category String,
    transaction_amount Decimal32(2),
    transaction_date Date,
    customer_id String
) ENGINE = Kafka(
    'kafka:9092',
    'teta_ml_data',
    'clickhouse-consumer-group',
    'JSONEachRow'
);