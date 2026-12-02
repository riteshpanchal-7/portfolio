"""Download the Olist Brazilian E-Commerce dataset into data/raw/.

Original source: Kaggle, "Brazilian E-Commerce Public Dataset by Olist"
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce  (CC BY-NC-SA 4.0)

This script pulls a gzipped copy of the same files from a public GitHub mirror so the
project runs without a Kaggle login. You can also download from Kaggle and gzip the CSVs.
"""
from pathlib import Path
from urllib.request import urlretrieve

MIRROR = "https://media.githubusercontent.com/media/cognitrilha/datasets/main/olist_dataset/"
FILES = [
    "olist_orders_dataset.csv.gz",
    "olist_order_items_dataset.csv.gz",
    "olist_order_payments_dataset.csv.gz",
    "olist_order_reviews_dataset.csv.gz",
    "olist_customers_dataset.csv.gz",
    "olist_products_dataset.csv.gz",
    "olist_sellers_dataset.csv.gz",
    "product_category_name_translation.csv.gz",
]

out = Path(__file__).parent / "raw"
out.mkdir(exist_ok=True)
for f in FILES:
    target = out / f
    if target.exists():
        print(f"already have {f}")
        continue
    print(f"downloading {f} ...")
    urlretrieve(MIRROR + f, target)
print("done")
