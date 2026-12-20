import io
import os
import sys
import time
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8")

PG_HOST = os.getenv("PGHOST", "localhost")
PG_PORT = os.getenv("PGPORT", "5432")
PG_DB = os.getenv("PGDATABASE", "datn_olist")
PG_USER = os.getenv("PGUSER", "postgres")
PG_PASS = os.getenv("PGPASSWORD", "your_postgres_password_here")

engine = create_engine(
    f"postgresql+psycopg2://{PG_USER}:{PG_PASS}@{PG_HOST}:{PG_PORT}/{PG_DB}"
)

DATA_DIR = Path(__file__).resolve().parent.parent / "data"


def import_table(csv_file, table_name, dtype=None, parse_dates=None):
    print(f"[INFO] Dang nap bang {table_name}...", end=" ")
    t0 = time.time()
    df = pd.read_csv(DATA_DIR / csv_file, dtype=dtype, parse_dates=parse_dates)
    df.to_sql(table_name, engine, if_exists="append", index=False, method="multi", chunksize=1000)
    print(f"[OK] {len(df):,} dong ({time.time() - t0:.1f}s)")


if __name__ == "__main__":
    import_table("olist_customers_dataset.csv", "customers")
    import_table("olist_products_dataset.csv", "products")
    import_table("olist_sellers_dataset.csv", "sellers")
    import_table(
        "olist_orders_dataset.csv",
        "orders",
        parse_dates=[
            "order_purchase_timestamp",
            "order_approved_at",
            "order_delivered_carrier_date",
            "order_delivered_customer_date",
            "order_estimated_delivery_date",
        ],
    )
    import_table(
        "olist_order_items_dataset.csv",
        "order_items",
        parse_dates=["shipping_limit_date"],
    )
    import_table("olist_order_payments_dataset.csv", "order_payments")
    import_table(
        "olist_order_reviews_dataset.csv",
        "order_reviews",
        parse_dates=["review_creation_date", "review_answer_timestamp"],
    )
    import_table("customer_features.csv", "customer_features")

    print("\n[DONE] Nap du lieu vao PostgreSQL hoan tat.")
    tables = [
        "customers", "orders", "products", "sellers",
        "order_items", "order_payments", "order_reviews", "customer_features",
    ]
    with engine.connect() as conn:
        for t in tables:
            row = conn.execute(text(f"SELECT COUNT(*) FROM {t}")).fetchone()
            print(f"  {t:<22}: {row[0]:>8,} dong")
