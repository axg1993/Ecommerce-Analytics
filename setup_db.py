"""Import Olist CSVs into an empty PostgreSQL database, then create analytical views."""
from pathlib import Path
import os
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

ROOT = Path(__file__).resolve().parent
load_dotenv(ROOT / ".env")
engine = create_engine(URL.create(
    "postgresql+psycopg2", username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"), host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT", "5432")), database=os.getenv("DB_NAME"),
))
tables = {
    "olist_customers_dataset": [],
    "olist_geolocation_dataset": [],
    "olist_orders_dataset": ["order_purchase_timestamp", "order_approved_at",
        "order_delivered_carrier_date", "order_delivered_customer_date", "order_estimated_delivery_date"],
    "olist_order_items_dataset": ["shipping_limit_date"],
    "olist_order_payments_dataset": [],
    "olist_order_reviews_dataset": ["review_creation_date", "review_answer_timestamp"],
    "olist_products_dataset": [],
    "olist_sellers_dataset": [],
    "product_category_name_translation": [],
}
if __name__ == "__main__":
    with engine.begin() as conn:
        for table, dates in tables.items():
            for i, batch in enumerate(pd.read_csv(ROOT / "data" / f"{table}.csv",
                        encoding="utf-8-sig", parse_dates=dates, chunksize=25000)):
                batch.to_sql(table, conn, index=False,
                             if_exists="fail" if i == 0 else "append", chunksize=1000)
            print(f"Imported {table}")
        conn.execute(text((ROOT / "analytical_views.sql").read_text()))
    engine.dispose()
