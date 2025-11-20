ATTACH TABLE _ UUID '5f41868b-ef27-4003-adf0-c169c505ebf2'
(
    `transaction_id` String,
    `state` String,
    `category` String,
    `transaction_amount` Decimal(9, 2),
    `transaction_date` Date,
    `customer_id` String
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(transaction_date)
ORDER BY (state, category, transaction_date)
SETTINGS index_granularity = 8192
