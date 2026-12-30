# Olist E-Commerce SQL Reconciliation & Excel Report

A Junior Data Analytics project combining **Python (`pandas`)**, multi-table **SQL (SQLite)** with `CTE`s and `JOIN`s, and an **Excel reporting workbook** (`reports/olist_report.xlsx`).

## Dataset
- **Source:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Scope:** 6 core tables loaded into SQLite (`olist.db`): `orders` (`99,441`), `order_items` (`112,650`), `order_payments` (`103,886`), `customers` (`99,441`), `products` (`32,951`), `category_translation` (`71`). Raw CSVs and `.db` are gitignored.

## Key SQL Queries (`sql/`)
- `01_order_reconciliation.sql`: reconciles expected order totals (`price + freight_value`) vs actual payments using **CTEs before `LEFT JOIN`** to avoid fan-out row duplication.
- `02_monthly_sales.sql`: monthly delivered revenue and unique buyers using `customer_unique_id` via `JOIN customers`.
- `03_top_categories.sql`: top 15 product categories using a **4-table `JOIN`** (`order_items`, `orders`, `products`, `category_translation`).

## Order Reconciliation Summary (`01_order_reconciliation.sql`)
| Status | Orders | Expected Total | Payment Total | Diff |
| --- | ---: | ---: | ---: | ---: |
| `delivered` | 96,478 | 15,419,773.75 | 15,422,461.77 | 2,688.02 |
| `shipped` | 1,107 | 177,129.34 | 177,213.96 | 84.62 |
| `canceled` | 625 | 105,885.72 | 143,255.60 | 37,369.88 |
| `unavailable` | 609 | 2,140.49 | 126,479.51 | 124,339.02 |
| `processing` | 301 | 69,394.11 | 69,394.11 | 0.00 |

## Key Insights
- **Reconciliation:** `delivered` orders match within **~0.02%**, while `unavailable` (`+124,339.02`) and `canceled` (`+37,369.88`) carry recorded payments without matching item lines.
- **Seasonality:** Delivered revenue grew ~9× from `2017-01` (`127,545.67`) to the Black Friday peak in `2017-11` (`1,153,528.05`).
- **Top Categories:** `health_beauty` leads revenue, `watches_gifts` ranks #2 with the highest average item price, and `bed_bath_table` leads unit volume and freight cost.

## How to Run
1. Put the Olist CSV files into `data/raw/`.
2. `pip install -r requirements.txt`
3. `python src/load_db.py`
4. `python src/run_sql.py` *(generates CSV outputs in `reports/`)*
5. Open `reports/olist_report.xlsx` for the formatted tables and charts.
