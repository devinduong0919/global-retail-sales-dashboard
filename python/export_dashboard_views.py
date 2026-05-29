"""Export dashboard-ready SQLite views to CSV files.

Usage:
    python python/export_dashboard_views.py --db data/global_retail.db --output-dir data/cleaned
"""
from __future__ import annotations

import argparse
import sqlite3
from pathlib import Path

import pandas as pd

VIEWS = [
    "vw_executive_summary",
    "vw_monthly_sales",
    "vw_product_performance",
    "vw_region_performance",
    "vw_store_performance",
    "vw_customer_segments",
    "vw_order_detail",
]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--db", required=True, help="SQLite database path")
    parser.add_argument("--output-dir", required=True, help="Folder to save exported CSVs")
    args = parser.parse_args()

    db_path = Path(args.db)
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    if not db_path.exists():
        raise FileNotFoundError(f"Database not found: {db_path}")

    with sqlite3.connect(db_path) as conn:
        for view in VIEWS:
            df = pd.read_sql_query(f"SELECT * FROM {view}", conn)
            output_path = output_dir / f"{view}.csv"
            df.to_csv(output_path, index=False)
            print(f"Exported {len(df):,} rows to {output_path}")


if __name__ == "__main__":
    main()
