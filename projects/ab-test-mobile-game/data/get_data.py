"""Download the Cookie Cats A/B test dataset into data/raw/.

Original source: Tactile Entertainment's "Cookie Cats" A/B test, published as a DataCamp project
and on Kaggle (https://www.kaggle.com/datasets/mursideyarkin/mobile-games-ab-testing-cookie-cats).
90,189 players randomly assigned to have the first gate at level 30 (control) or level 40.
This script pulls a copy from a public GitHub mirror.
"""
from pathlib import Path
from urllib.request import urlretrieve

URL = "https://raw.githubusercontent.com/Priyal-2005/cookie-cats-ab-test/main/data/raw/cookie_cats.csv"
out = Path(__file__).parent / "raw"
out.mkdir(exist_ok=True)
target = out / "cookie_cats.csv"
if not target.exists():
    print("downloading cookie_cats.csv ...")
    urlretrieve(URL, target)
print("done")
