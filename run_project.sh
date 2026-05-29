#!/usr/bin/env bash
set -euo pipefail

INPUT_DIR=${1:-data/raw_sample}
DB_PATH=${2:-data/global_retail.db}
OUTPUT_DIR=${3:-data/cleaned}

python python/load_csv_to_sqlite.py --input-dir "$INPUT_DIR" --db "$DB_PATH"
python python/export_dashboard_views.py --db "$DB_PATH" --output-dir "$OUTPUT_DIR"

echo "Project run complete. Dashboard CSVs are in $OUTPUT_DIR"
