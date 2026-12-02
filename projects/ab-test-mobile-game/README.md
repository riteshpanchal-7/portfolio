# A/B test: should the first gate move from level 30 to level 40?
**Experimentation · Python (pandas, SciPy, statsmodels) · Chart.js**

**[▶ Live dashboard](https://riteshpanchal-7.github.io/portfolio/projects/ab-test-mobile-game/dashboard/)** · [Notebook](analysis.ipynb)

> **Decision: keep the gate at level 30.** Moving it to level 40 lowered 7-day retention by 0.82 percentage points (p = 0.0016), about 820 fewer active players on day 7 per 100,000 installs.

![Bootstrap distribution](images/bootstrap.png)

## Business problem
In the mobile puzzle game *Cookie Cats*, players reach a gate that makes them wait or pay before continuing. The product team tested moving the first gate from level 30 to level 40, expecting a later gate to keep players engaged longer. The question was whether to ship it.

## Data
[Cookie Cats A/B test](https://www.kaggle.com/datasets/mursideyarkin/mobile-games-ab-testing-cookie-cats): 90,189 players randomly assigned at install. For each player it records the rounds played in the first 14 days, and whether they returned on day 1 and day 7.

## Approach
1. **Experiment health checks:** duplicates, missing data, outliers (one bot-like user removed), **sample ratio mismatch** test, and a pre-gate balance check
2. **Funnel** by group
3. **Power analysis:** minimum detectable effect at 80% power
4. **Primary and secondary metrics:** two-proportion z-tests with 95% confidence intervals for 7-day and 1-day retention
5. **Bootstrap** (2,000 resamples) to check the direction of the effect
6. **Guardrail:** rounds played (Mann-Whitney U)
7. **Business impact** and recommendation

## Results
| Metric | Gate 30 | Gate 40 | Difference | 95% CI | p-value |
|---|---|---|---|---|---|
| **7-day retention** (primary) | 19.02% | 18.20% | **−0.82 pp** | −1.33 to −0.31 | **0.0016** |
| 1-day retention | 44.82% | 44.23% | −0.59 pp | −1.24 to +0.06 | 0.074 |
| Median rounds (guardrail) | 17 | 16 | n.s. | – | 0.05 |

- Gate 40 was worse on 7-day retention in **every one of 2,000 bootstrap resamples**.
- The test could detect a **0.75 pp** effect at 80% power, so it was adequately sized.
- **Caveat:** there's a small sample-ratio mismatch (49.6% / 50.4%, p = 0.009). Pre-gate behaviour is the same in both groups, so it doesn't appear to bias the result, but it should be raised with engineering.

![Funnel](images/funnel.png)

## Recommendation
**Don't ship gate 40.** An earlier gate seems to act as a forced break that brings players back later. Next steps:
- Fix the assignment imbalance.
- Test the gate *experience* (shorter wait, free daily unlock) rather than its position.
- Add revenue data to future readouts.

## How to run
```bash
pip install pandas numpy scipy statsmodels matplotlib jupyter
python data/get_data.py
jupyter nbconvert --to notebook --execute --inplace analysis.ipynb
```
