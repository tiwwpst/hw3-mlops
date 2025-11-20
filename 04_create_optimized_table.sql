CREATE TABLE IF NOT EXISTS teta_ml_data_optimized (
    transaction_id String,
    state LowCardinality(String),
    category LowCardinality(String),
    transaction_amount Decimal32(2),
    transaction_date Date,
    customer_id String
) ENGINE = MergeTree()
PARTITION BY toYYYYMM(transaction_date)
ORDER BY (state, category, transaction_date)
SETTINGS index_granularity = 8192;