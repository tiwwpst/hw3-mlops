import pandas as pd
from kafka import KafkaProducer
import json
import time
from datetime import datetime

def send_csv_to_kafka(csv_file_path, kafka_topic, bootstrap_servers=['kafka:9092']):
    try:
        df = pd.read_csv(csv_file_path)
        print(f"Successfully read CSV file with {len(df)} rows")
        print(f"Columns: {df.columns.tolist()}")
    except Exception as e:
        print(f"Error reading CSV file: {e}")
        return

    try:
        producer = KafkaProducer(
            bootstrap_servers=bootstrap_servers,
            value_serializer=lambda x: json.dumps(x).encode('utf-8'),
            request_timeout_ms=30000,
            retries=5
        )
        print("Kafka producer initialized successfully")
    except Exception as e:
        print(f"Error initializing Kafka producer: {e}")
        return

    successful_messages = 0
    for index, row in df.iterrows():
        try:
            message = {
                'transaction_id': f"txn_{index}",
                'state': row.get('us_state', ''),
                'category': row.get('cat_id', ''),
                'transaction_amount': float(row.get('amount', 0)),
                'transaction_date': row.get('transaction_time', '').split()[0] if pd.notna(row.get('transaction_time')) else '1970-01-01',
                'customer_id': f"{row.get('name_1', '')}_{row.get('name_2', '')}"
            }
            
            for key, value in message.items():
                if pd.isna(value):
                    message[key] = '' if isinstance(value, str) else 0
            
            producer.send(kafka_topic, value=message)
            successful_messages += 1
            
            if successful_messages % 1000 == 0:
                print(f"Sent {successful_messages} messages...")
                
        except Exception as e:
            print(f"Error sending message {index}: {e}")
            print(f"Problematic row: {row}")
    
    producer.flush()
    print(f"Successfully sent {successful_messages} messages to Kafka topic {kafka_topic}")

if __name__ == "__main__":
    print("Starting CSV to Kafka data producer...")
    send_csv_to_kafka('train.csv', 'teta_ml_data')