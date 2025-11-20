## Структура:
hw3/
├── .gitignore
├── README.md
├── docker-compose.yml # Docker конфигурация
├── 01_create_main_table.sql # Основные таблицы ClickHouse
├── 02_create_kafka_table.sql # Kafka-таблицы
├── 03_create_materialized_view.sql # Материализованные представления
├── 04_create_optimized_table.sql # Оптимизированные таблицы
├── kafka_prod.py # Скрипт загрузки данных в Kafka
├── requirements.txt # Зависимости
├── train.csv # Исходные данные
└── result.csv # Результат аналитики (создается автоматически)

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