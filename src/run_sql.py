from pathlib import Path
import sqlite3
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent.parent
DB_PATH = BASE_DIR / "data" / "processed" / "olist.db"
SQL_DIR = BASE_DIR / "sql"
OUT_DIR = BASE_DIR / "reports"
OUT_DIR.mkdir(parents=True, exist_ok=True)

with sqlite3.connect(DB_PATH) as conn:
    for sql_file in sorted(SQL_DIR.glob("*.sql")):
        print(f"\n=== {sql_file.name} ===")
        query = sql_file.read_text(encoding="utf-8")
        result = pd.read_sql_query(query, conn)
        print(result.to_string(index=False))
        result.to_csv(OUT_DIR / f"{sql_file.stem}.csv", index=False)