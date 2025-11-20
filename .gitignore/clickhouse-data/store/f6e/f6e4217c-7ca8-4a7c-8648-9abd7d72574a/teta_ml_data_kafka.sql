ATTACH TABLE _ UUID '7e164b87-bc89-4da5-a15e-09a6a2f69243'
(
    `transaction_id` String,
    `state` String,
    `category` String,
    `transaction_amount` Decimal(9, 2),
    `transaction_date` Date,
    `customer_id` String
)
ENGINE = Kafka('kafka:9092', 'teta_ml_data', 'clickhouse-consumer-group', 'JSONEachRow')
