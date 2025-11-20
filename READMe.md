## Структура:
hw3/
├── .gitignore
├── README.md
├── docker-compose.yml
├── 01_create_main_table.sql
├── 02_create_kafka_table.sql
├── 03_create_materialized_view.sql
├── 04_create_optimized_table.sql
├── kafka_prod.py
├── requirements.txt
├── train.csv
└── result.csv

## Перед запуском

1. **Скачайте данные** с Kaggle:
   ```bash
   # Перейдите по ссылке и скачайте train.csv:
   # https://www.kaggle.com/competitions/teta-ml-1-2025/data?select=train.csv
   # Поместите файл train.csv в корень проекта

## Запуск проекта

```bash
# 1. Запуск инфраструктуры
docker compose up -d zookeeper kafka clickhouse

# 2. Загрузка данных
docker compose up data-producer
