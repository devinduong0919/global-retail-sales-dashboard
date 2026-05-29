"""Load Global Electronics Retailer CSV files into SQLite and run SQL transforms.

Usage:
    python python/load_csv_to_sqlite.py --input-dir data/raw_sample --db data/global_retail.db
    python python/load_csv_to_sqlite.py --input-dir data/raw --db data/global_retail.db
"""
from __future__ import annotations

import argparse
import sqlite3
from pathlib import Path

import pandas as pd

REQUIRED_FILES = {
    "Customers.csv": "stg_customers",
    "Products.csv": "stg_products",
    "Stores.csv": "stg_stores",
    "Sales.csv": "stg_sales",
    "Exchange_Rates.csv": "stg_exchange_rates",
}


def run_sql_file(conn: sqlite3.Connection, path: Path) -> None:
    sql = path.read_text(encoding="utf-8")
    conn.executescript(sql)
    conn.commit()


def load_csv(conn: sqlite3.Connection, csv_path: Path, table_name: str) -> None:
    df = pd.read_csv(csv_path)
    df.to_sql(table_name, conn, if_exists="append", index=False)
    print(f"Loaded {len(df):,} rows into {table_name} from {csv_path.name}")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--input-dir", required=True, help="Folder containing raw CSV files")
    parser.add_argument("--db", required=True, help="Output SQLite database path")
    args = parser.parse_args()

    project_root = Path(__file__).resolve().parents[1]
    sql_dir = project_root / "sql"
    input_dir = Path(args.input_dir)
    db_path = Path(args.db)
    db_path.parent.mkdir(parents=True, exist_ok=True)

    missing = [file for file in REQUIRED_FILES if not (input_dir / file).exists()]
    if missing:
        raise FileNotFoundError(
            f"Missing required files in {input_dir}: {', '.join(missing)}"
        )

    if db_path.exists():
        db_path.unlink()

    with sqlite3.connect(db_path) as conn:
        run_sql_file(conn, sql_dir / "01_create_tables.sql")
        for csv_file, table_name in REQUIRED_FILES.items():
            load_csv(conn, input_dir / csv_file, table_name)
        run_sql_file(conn, sql_dir / "02_data_cleaning.sql")
        run_sql_file(conn, sql_dir / "05_dashboard_views.sql")

        checks = pd.read_sql_query(
            """
            SELECT 'fact_sales' AS table_name, COUNT(*) AS row_count FROM fact_sales
            UNION ALL SELECT 'dim_customer', COUNT(*) FROM dim_customer
            UNION ALL SELECT 'dim_product', COUNT(*) FROM dim_product
            UNION ALL SELECT 'dim_store', COUNT(*) FROM dim_store;
            """,
            conn,
        )
        print("\nModel build complete:")
        print(checks.to_string(index=False))
        print(f"\nDatabase saved to: {db_path}")


if __name__ == "__main__":
    main()
