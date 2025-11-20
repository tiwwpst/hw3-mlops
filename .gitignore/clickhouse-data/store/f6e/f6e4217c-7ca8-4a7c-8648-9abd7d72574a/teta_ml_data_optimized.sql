ATTACH TABLE _ UUID '3842c6c4-95f5-430a-8758-4e3d4fb34598'
(
    `transaction_id` String,
    `state` LowCardinality(String),
    `category` LowCardinality(String),
    `transaction_amount` Decimal(9, 2),
    `transaction_date` Date,
    `customer_id` String
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(transaction_date)
ORDER BY (state, category, transaction_date)
SETTINGS index_granularity = 8192
