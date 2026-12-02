"""Download the Online Retail II dataset into data/raw/.

Original source: UCI Machine Learning Repository, "Online Retail II" (Chen, 2019)
https://archive.ics.uci.edu/dataset/502/online+retail+ii  (CC BY 4.0)

Transactions from a UK-based online gift retailer, Dec 2009 to Dec 2011.
This script pulls a zipped CSV copy of the same data from a public GitHub mirror.
"""
from pathlib import Path
from urllib.request import urlretrieve

URL = "https://media.githubusercontent.com/media/dsfsi/dsfsi-datasets/master/data/cos781/online_retail_II.csv.zip"
out = Path(__file__).parent / "raw"
out.mkdir(exist_ok=True)
target = out / "online_retail_II.csv.zip"
if not target.exists():
    print("downloading online_retail_II.csv.zip (~15 MB) ...")
    urlretrieve(URL, target)
print("done")
