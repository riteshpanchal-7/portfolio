# Customer retention & RFM segmentation: where should marketing spend go?
**Customer analytics · Python (pandas, seaborn) · Excel deliverable · Chart.js**

**[▶ Live dashboard](https://riteshpanchal-7.github.io/portfolio/projects/customer-retention-rfm/dashboard/)** · [Notebook](analysis.ipynb) · [Excel target list](outputs/rfm_segments.xlsx)

![Cohort retention heatmap](images/cohort_heatmap.png)

## Business problem
A UK online gift retailer wants to know:
1. How well does it keep new customers?
2. Which customers drive revenue, and which valuable customers are slipping away?
3. If it runs a win-back campaign, who should it target and what return can it expect?

## Data
[Online Retail II (UCI)](https://archive.ics.uci.edu/dataset/502/online+retail+ii): 1.07M transaction lines, Dec 2009–Dec 2011. After cleaning there are 776k lines, 5,852 customers, 36.6k orders and £17.1M revenue. The cleaning log is in the notebook: it removes missing customer IDs, cancellations, postage/fee lines and duplicates.

## Approach
1. **Clean and audit** the data, logging the rows removed at every step
2. **Monthly KPIs:** revenue, active, new and returning customers
3. **Cohort retention:** monthly cohorts by first-purchase month, plus time to second order
4. **RFM scoring** (quintiles) mapped to 10 standard segments
5. **Backtest:** rebuild the segments on Dec 2010 data and check who actually returned over the next 12 months
6. **Win-back ROI scenarios** with clearly labelled assumptions
7. **Excel export** for the marketing team: a segment summary, the ROI table and an 829-customer target list

## Key findings
- **Champions + Loyal = 34% of customers, 79% of revenue** (£13.4M).
- **New customers drift:** about 21% buy again in any given month; **72%** eventually re-order, but only **40% within 90 days** (median 77 days).
- **Holiday cohorts are weakest:** Oct–Dec 2010 cohorts retained at **12.6%** in months 1–3, vs **23.0%** for other cohorts.
- **£1.6M of past revenue is at risk** from 829 *At Risk* / *Can't Lose* customers who have been quiet for about a year.
- **The segments predict behaviour:** in the backtest, 61–64% of At Risk / Can't Lose customers returned within 12 months, vs 34% of Hibernating.
- **Win-back ROI:** a £2.5k campaign aimed at At Risk + Can't Lose returns **+56% to +368%**. The same playbook on Hibernating customers can lose money.

![Segment value](images/segment_value.png)

## Recommendations
1. **Win-back campaign** for the 829 At Risk + Can't Lose customers, run as an A/B test with a holdout group to measure the real uplift.
2. **Second-order nudge** at day 45–60, before the typical 77-day gap.
3. **January onboarding** for holiday-season customers.
4. **VIP care** for the 850 Champions, who bring in 52% of revenue.
5. **Low-cost email only** for Hibernating customers.

## How to run
```bash
pip install pandas numpy matplotlib seaborn openpyxl jupyter
python data/get_data.py
jupyter nbconvert --to notebook --execute --inplace analysis.ipynb
```

## Assumptions & limitations
The ROI inputs (£3 per contact, 10% voucher, 40% margin, 5–15% uplift) are assumptions, labelled in the notebook and easy to change. The true uplift can only come from a controlled test. Recency is measured from the end of the dataset (Dec 2011).
