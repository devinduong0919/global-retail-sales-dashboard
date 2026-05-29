.PHONY: sample full clean

sample:
	python python/load_csv_to_sqlite.py --input-dir data/raw_sample --db data/global_retail.db
	python python/export_dashboard_views.py --db data/global_retail.db --output-dir data/cleaned

full:
	python python/load_csv_to_sqlite.py --input-dir data/raw --db data/global_retail.db
	python python/export_dashboard_views.py --db data/global_retail.db --output-dir data/cleaned

clean:
	rm -f data/*.db
	rm -f data/cleaned/vw_*.csv
