# Why did customer satisfaction drop in Feb–Mar 2018?
**E-commerce KPI root-cause analysis · SQL (DuckDB) · Python · Chart.js**

**[▶ Live dashboard](https://riteshpanchal-7.github.io/portfolio/projects/olist-kpi-analysis/dashboard/)** · [Notebook](analysis.ipynb) · [SQL queries](sql/)

![Late deliveries vs review score](images/trend_late_vs_review.png)

## Business problem
Olist, a Brazilian e-commerce marketplace, saw its average review score fall from **~4.2 to 3.8** in February–March 2018, the lowest point in its history. I wanted to find out what caused it, where it happened, and what to change.

## Data
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce): about 96k delivered orders (Jan 2017–Aug 2018) across orders, items, reviews, customers and products tables.

## Approach
| Step | Question | Query |
|---|---|---|
| 1 | What do the headline KPIs look like? | [`01_kpi_overview.sql`](sql/01_kpi_overview.sql) |
| 2 | When did satisfaction drop, and by how much? | [`02_monthly_trend.sql`](sql/02_monthly_trend.sql) |
| 3 | Do late deliveries drive bad reviews? | [`03_late_vs_reviews.sql`](sql/03_late_vs_reviews.sql) + Welch t-test |
| 4 | Which leg of delivery slowed down: seller or carrier? | [`04_stage_decomposition.sql`](sql/04_stage_decomposition.sql) |
| 5 | Which states were affected? | [`05_state_breakdown.sql`](sql/05_state_breakdown.sql) |
| 6 | Would padding the promised date have fixed it? | [`06_buffer_simulation.sql`](sql/06_buffer_simulation.sql) |

## Key findings
- **Late delivery is the driver.** Month-level correlation between late % and review score is **−0.87**. Late orders average **2.57 stars** vs **4.30** on time, and 54% of late orders get a 1–2 star review vs 9% of on-time ones.
- **Late deliveries more than doubled** from 8.5% to **18.8%** in Feb–Mar 2018.
- **Carriers slowed down, not sellers.** Seller handling stayed flat at ~3.1 days. Carrier transit rose from **10.3 to 13.2 days (+28%)**, while promised delivery windows got *shorter*.
- **Rio de Janeiro was hit hardest:** a 36% late rate, and 25% of all late orders in the dip.
- **Impact:** about **1,400 extra late orders** and **~630 extra negative reviews** in two months.
- **Padding promises alone isn't enough.** Adding 3 days to every estimate only cuts the late rate from 18.8% to 13.8%.

![Delivery stage breakdown](images/stage_decomposition.png)

## Recommendations
1. **Weekly carrier SLA alert:** flag when average transit time rises more than a day above its 8-week trend.
2. **Region-aware delivery estimates:** add a dynamic buffer for RJ, ES and the Northeast when carriers are running slow.
3. **Proactive delay messages:** warn customers before a late order becomes a 1-star review.
4. **Don't tighten promised windows during peak periods.**

## How to run
```bash
pip install duckdb pandas matplotlib scipy jupyter
python data/get_data.py              # downloads the raw CSVs into data/raw/
jupyter nbconvert --to notebook --execute --inplace analysis.ipynb
```

## Limitations
This is observational data, so the link between lateness and reviews is a strong association, not a controlled experiment. The dataset doesn't name carriers, so the carrier finding is at the aggregate level.
