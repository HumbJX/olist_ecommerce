from pathlib import Path
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = BASE_DIR / "data" / "raw"

for csv_file in sorted(RAW_DIR.glob("*.csv")):
    df = pd.read_csv(csv_file)
    print(f"\n=== {csv_file.name} ===")
    print(f"Shape: {df.shape}")
    print("Columns:", df.columns.tolist())