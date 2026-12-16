# UAE FinPay — Neobank Customer Analytics

### Predictive Churn • CAC/LTV Unit Economics • Customer Segmentation • Transaction Anomaly Detection

![Python](https://img.shields.io/badge/Python-3.12-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-blue)
![dbt](https://img.shields.io/badge/dbt--Core-1.11-orange)
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-yellow)
![Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

> An end-to-end customer analytics project for a UAE digital-first neobank: customer economics, cohort retention, predictive churn, ML segmentation, transaction anomaly detection, and a three-page Power BI decision layer — built on a fully local, free stack.

**Portfolio disclosure:** UAE FinPay is a fictional company created for this portfolio. All customer, transaction and financial data is synthetic or adapted from public datasets (PaySim, IBM Telco Churn) and enriched with a UAE context (AED currency, emirate distribution, KYC-related fields).

**Built for:** Financial Analytics, Customer Analytics, Product Analytics, Business Intelligence and BI-with-ML roles in UAE fintech, digital payments and neobanking.

---

## Executive Summary

This project connects **customer economics, lifecycle analytics and machine learning** in one governed pipeline using **Python, PostgreSQL, dbt and Power BI**.

Instead of leaving ML output inside a notebook, model results are **written back to PostgreSQL**, modelled by dbt into governed marts, and consumed by the Power BI semantic model — so churn risk can be read next to CAC, LTV and revenue context by emirate and month in a single report.

```text
raw data → dbt staging → dbt marts → Python ML → PostgreSQL → dbt ML marts → Power BI
```

---

## Dashboard Preview

<p align="center">
  <img src="dashboards/page1_executive_overview.png" width="32%" alt="Executive Overview">
  <img src="dashboards/page2_churn_risk.png" width="32%" alt="Churn and Risk Analysis">
  <img src="dashboards/page3_segmentation_anomalies.png" width="32%" alt="Anomalies and Segment Economics">
</p>

Full-size pages with metric definitions are in the Power BI Decision Layer section below.

---

## Key Findings

| Area | Result |
|---|---|
| Best churn model | Logistic Regression — **AUC-ROC 0.8237** (5-fold out-of-fold) |
| Comparison model | Random Forest — AUC-ROC 0.7657 (5-fold out-of-fold) |
| Predicted churners | **1,326** of 7,043 modelled customers (18.8%), threshold 0.50; precision 65.6%, recall 46.5% |
| Monthly revenue at risk | **AED 387,029** |
| Churn model scope | 7,043 Telco-adapted customers, not the 50,000 onboarded customers |
| Revenue-to-date : CAC | **3.13x** for KYC-completed customers (**2.44x** across all 50,000 customers) |
| ML segmentation | KMeans, **k=3** (silhouette-selected, k tested 2–7) → resolves to two business labels |
| Segment split | **Hibernating 76.2%** (5,366) / **New Customers 23.8%** (1,677) |
| Anomaly detection | Isolation Forest, 5% contamination → **4,994 of 99,990 transactions** flagged (5.0%) |
| High-priority anomalies | **4,994** flagged transactions of AED 10,000 or more (every flag, since amount is the only input) |

A separate **rule-based** segment field in the dbt layer (`segment_strategy`) collapsed to a single tier, `GROWTH_SEGMENT`, across every profession. This is a synthetic-data limitation, documented here rather than presented as meaningful segmentation.

---

## Business Problem

A digital-first neobank needs more than dashboards that describe the past. Growth, product, finance and risk teams need to know:

- Which customers are likely to churn, and how much revenue that exposes.
- Which acquisition channels and professions produce customers worth their CAC.
- Where customers drop out between signup, KYC and activation, and how that differs by emirate.
- How retention evolves from M1 to M12 by signup cohort.
- Which transactions look unusual enough to send for manual review.
- Whether the customer base has real behavioural segments, or whether apparent segmentation is a data artefact.

## Business Objectives

1. Map the onboarding funnel and drop-off by emirate.
2. Quantify CAC, LTV and payback by channel, profession and emirate.
3. Track M1–M12 cohort retention, MAU and ARPU.
4. Predict churn probability and convert it to revenue at risk.
5. Segment customers with unsupervised learning.
6. Flag anomalous transactions for review.
7. Deliver all of the above through one Power BI semantic model.

---

## Data Lineage

![UAE FinPay Data Lineage](docs/lineage.png)

```text
Raw / adapted source data (PaySim • synthetic onboarding • Telco churn)
        ↓
PostgreSQL raw schema
        ↓
dbt staging (3 views): cleaning • standardisation • UAE adaptation
        ↓
dbt marts (7 tables): finance • product • risk
        ↓
Python ML layer: churn prediction • segmentation • anomaly detection
        ↓
ML outputs written back to PostgreSQL (raw.ml_churn_predictions, raw.ml_anomaly_scores)
        ↓
dbt ML marts (2 tables): fct_churn_predictions • fct_anomaly_scores
        ↓
Power BI semantic model (DimEmirate, DimMonth, DAX measures)
        ↓
3-page decision layer
```

---

## Technology Stack

| Layer | Technology |
|---|---|
| Language / ML | Python 3.12, pandas, scikit-learn |
| Warehouse | PostgreSQL 17 |
| Transformation | dbt Core 1.11 (12 models, 60 data tests) |
| BI | Power BI Desktop, DAX (PBIP + PBIX) |
| Version control | Git / GitHub |

The project deliberately uses a **local stack with no cloud dependency**, so it can be reproduced without paid services.

## Data Scale

| Item | Value |
|---|---|
| Customers onboarded (synthetic) | 50,000 |
| Transactions (PaySim stratified sample, after staging) | 99,990 |
| Customers in the churn model (Telco-adapted) | 7,043 |
| Emirate mix (synthetic weights) | Dubai 45% • Abu Dhabi 25% • Sharjah 20% • Ajman 10% |
| Currency | AED, converted at 3.67 |
| Timeline | Synthetic timestamps from 1 Jan 2026 at 5-minute intervals, ending mid-December 2026 |

---

## Analytical Framework

### 1. Onboarding & Customer Analytics
Signup volume, KYC completion, time to KYC, time to first transaction and activation by emirate (`fct_onboarding_funnel`).
*Question: where are customers lost between signup and activation?*

### 2. Customer Economics
CAC, LTV, ARPU and payback period by emirate, channel and profession (`fct_cac_ltv`, `fct_segment_performance`).
*Question: which acquisition sources create economically attractive customers?*

### 3. Cohort Retention
M1-M12 retention by signup cohort (`fct_cohort_retention`), read alongside MAU and ARPU (`fct_mau_arpu`). Cells are blank until a cohort is old enough (M12: 11 of 18 cohorts, average 38.6%). Synthetic tenure is not consistent with signup month, so the curves are illustrative.
*Question: how would retention be tracked by cohort? The synthetic curves are illustrative only.*

### 4. Churn Prediction & Revenue at Risk
- **Features:** tenure, monthly revenue, wallet / savings / investment adoption, feature-adoption count, and the RFM-style `churn_risk_score` from dbt.
- **Method:** Logistic Regression (scaled features) and Random Forest (100 trees) compared; an 80/20 hold-out chose the model (AUC 0.8232 vs 0.7712). Churn outputs come from 5-fold out-of-fold predictions.
- **Output:** churn probability, predicted churn flag (probability > 0.50), segment label and monthly revenue per customer, written back to PostgreSQL.
- **Revenue at risk:** sum of monthly revenue for customers flagged as predicted churners.

### 5. Customer Segmentation
KMeans on tenure, monthly revenue, feature adoption and in-sample churn probability. Silhouette score chose **k=3**. The three clusters were mapped by rule to two business labels: **Hibernating** and **New Customers**.

### 6. Large-Transaction Review Queue (Anomaly Detection)
Isolation Forest (100 trees, 5% contamination) on amount_aed only. The source is_fraud label is not a model input (it was removed after review). Flags are **analytical review signals, not fraud determinations**, and are tiered in dbt:

| Tier | Rule |
|---|---|
| HIGH_PRIORITY | anomaly and amount ≥ AED 10,000 |
| MEDIUM_PRIORITY | anomaly and amount ≥ AED 5,000 |
| LOW_PRIORITY | any other anomaly |

Of the 4,994 flagged transactions, every one is AED 10,000 or more (HIGH_PRIORITY); the MEDIUM_PRIORITY and LOW_PRIORITY tiers are empty. With amount as the only input, the model behaves like a top-5%-by-amount rule (see Limitations).

---

## Power BI Decision Layer

The Power BI report has three pages, built on the dbt marts through PostgreSQL, with a shared emirate slicer and a custom UAE FinPay theme. The semantic model contains 21 DAX measures in a dedicated `_Measures` table.

### Page 1 — Executive Overview

Customers onboarded (50,000), revenue-to-date (AED 20,300,625), KYC-completed CAC (AED 6,476,928), revenue-to-date : CAC (3.13x), unit economics by emirate and the onboarding funnel by emirate. Every KYC-completed customer made a first transaction (100%), a property of the synthetic data. Dubai leads in absolute terms because of its 45% synthetic weighting.

![Power BI — Page 1: Executive Overview](dashboards/page1_executive_overview.png)

### Page 2 — Churn & Risk Analysis

Average churn probability (26.6%), predicted churners (1,326), high-value customers at risk (179, rule-based), monthly revenue at risk (AED 387,029), the risk-tier distribution and a ranked list of top churn-risk customers. Probabilities are 5-fold out-of-fold.

![Power BI — Page 2: Churn & Risk Analysis](dashboards/page2_churn_risk.png)

### Page 3 — Anomalies and Segment Economics

Flagged transactions (4,994), flagged value (AED 46.96bn), flagged share of value (51.8%), average flagged amount, segment economics by profession (revenue-to-date vs CAC, all customers) and the Large-Transaction Review Queue. All professions fall in the same GROWTH_SEGMENT tier. Amounts are scaled PaySim values, not realistic neobank figures.

![Power BI — Page 3: Anomalies and Segment Economics](dashboards/page3_segmentation_anomalies.png)

### Metric Definitions

| Metric | Definition |
|---|---|
| Revenue at Risk | Sum of monthly revenue for customers with predicted churn flag = 1 |
| Predicted Churners | Count of customers with predicted churn flag = 1 |
| Revenue-to-date : CAC | Total LTV ÷ total CAC across KYC-completed customers (`fct_cac_ltv`); 2.44x across all customers |
| High Value At Risk | **Rule-based** RFM flag: monthly revenue ≥ AED 300 and risk score ≥ 8 (`fct_churn_signals`) — separate from the ML prediction |
| High Priority Anomalies | Anomalies of AED 10,000 or more |
| flagged transaction value (synthetic) | Sum of amounts for all flagged anomalies |

---

## Python & Machine Learning Analysis

The notebook `notebooks/uae_finpay_neobank_ai_analytics.ipynb` trains the three models, writes results to PostgreSQL and saves the charts below.

### Churn model — probability distribution and drivers

Monthly revenue and tenure are the dominant drivers in the Random Forest importance ranking.

![Churn Model Analysis](charts/05_churn_prediction_model.png)

### Customer segmentation — distribution and revenue by segment

![Customer Segmentation](charts/06_customer_segmentation.png)

---

## Business Impact

**Growth & Marketing** — compare acquisition channels on CAC-to-LTV, not volume; size the revenue exposed to predicted churn.

**Product** — monitor MAU and ARPU, activation and KYC friction, and behavioural segments.

**Finance** — connect acquisition spend to LTV; track revenue exposure from predicted churn.

**Risk & Operations** — prioritise customers by predicted churn risk; surface anomalous transactions for human review, separate from confirmed fraud.

## Business Recommendations

1. **Start retention outreach with the 600 CRITICAL-tier customers.** They carry AED 182,404 of monthly revenue, 47% of the AED 387,029 at risk. This is exposure, not expected savings, so test the outreach against a control group.
2. **Judge channels on CAC-to-LTV economics**, not acquisition volume.
3. **Watch early-lifecycle behaviour** (KYC completion, time to first transaction) to find activation friction.
4. **Do not act on the cohort or monthly-active trends yet.** Both are shaped by how the data was generated (Limitations 13 and 19); collect real event data first.
5. **Treat anomaly flags as a review queue** that needs human investigation before any conclusion.
6. **Monitor segmentation stability** over time, especially on synthetic or adapted data.

These are analytical recommendations from a portfolio model, not operational instructions for a regulated institution.

---

## Data Quality & Methodology Notes

- **dbt:** 12 models (3 staging views, 9 mart tables) and 60 data tests passing across staging and mart models.
- **Staging filter:** `stg_transactions` keeps only rows with `amount_aed > 0`, which removes 10 zero-amount rows (all fraud-labelled), so staging, `fct_mau_arpu` and `fct_wallet_adoption` carry 99,990 of the 100,000 raw transactions. `fct_cac_ltv` and `fct_cohort_retention` include only KYC-completed customers (38,907 of 50,000); the 11,093 customers without KYC have no first transaction and no positive LTV.
- **SQL validation:** `sql_analysis/neobank_data_validation.sql` runs 72 pass/fail checks (17 data quality, 23 business rules, 11 reconciliation, 14 README figures, 7 model-input, ratio, cohort and tier-gap checks) plus 5 informational ID-coverage rows; all pass.
- **Sources:** PaySim-derived transactions, synthetic onboarding data, Telco churn adapted to a neobank context, and Python-generated ML outputs.
- **PaySim amounts** are multiplied by 3.67 to express them in AED.
- Churn probabilities, predicted churners and revenue at risk are 5-fold out-of-fold: each customer is scored by a model not trained on them.

## Limitations

1. Data is synthetic or adapted from public datasets, not proprietary UAE banking data; behaviour may not match a real UAE neobank.
2. The churn model is trained on 7,043 Telco-adapted customers; its performance reflects that dataset and feature set.
3. Predicted churn is a probability, and revenue at risk is an exposure estimate, not realised loss.
4. Out-of-fold scoring is not out-of-time validation; a production model would need a time-based test and monitoring.
5. The Isolation Forest is unsupervised and scores amount_aed only; the fraud label is not an input. Contamination is set to 5%, so about 5% of transactions are flagged by construction, and because only amount is scored the flags are the largest amounts. In this sample 2,047 of the 4,990 labelled-fraud rows (41%) are among the flags and 41% of the flags are labelled fraud; the sample was stratified to about 5% fraud, so these overlap figures say nothing about real-world precision.
6. The rule-based dbt segmentation collapsed to a single `GROWTH_SEGMENT` tier; the KMeans clusters resolved to two labels.
7. Revenue-to-date : CAC is 3.13x for KYC-completed customers (`fct_cac_ltv`) but 2.44x across all 50,000 customers, because customers who never complete KYC add acquisition cost without proportionate LTV. The lower all-customer figure (also used in `fct_segment_performance`) is the more conservative view.
8. Synthetic timestamps run to mid-December 2026, so the final month in trend charts is partial.
9. Customer IDs are generated independently in the onboarding (`NC_1xxxxx`), churn (`NC_2xxxxx`) and transaction datasets, so there is no customer-level join across them. The Power BI model connects them at emirate and month level, not per customer. Matching IDs do occur by coincidence (4804 of 95117 raw transaction customer IDs match an onboarding ID, 650 of 7043 churn customers match a transaction ID, 0 match between churn and onboarding; see CV-01 to CV-05 in `sql_analysis/`) and none is used for a join.
10. In the synthetic onboarding data, LTV equals monthly revenue × tenure (1–18 months), so it represents revenue to date rather than a forward-looking lifetime value.
11. The neobank feature flags in the churn data are proxies mapped from Telco fields (phone service → `has_wallet`, multiple lines → `has_savings`, fibre internet → `has_investment`).
12. The project has not been validated by a regulated institution, MLRO, compliance officer or external auditor.
13. Transaction customer IDs are the last six digits of the PaySim account name, so almost every transaction has its own customer (99,990 transactions, 95,109 distinct IDs). Monthly active counts therefore track transactions per month (days in the month x 288 at the 5-minute cadence) and say nothing about customer behaviour; emirate is also assigned per transaction at random, so one ID can appear in several emirates and the sum of MAU over emirates slightly exceeds the distinct count (8,913 vs 8,891 in January). The final month ends on 14 December 2026.
14. PaySim does not state a currency. Amounts are multiplied by 3.67 only to give the transactions an AED scale (average AED 907,015; maximum AED 256,484,304), which is not realistic for a retail neobank. Flagged transaction value (AED 46.96bn) is a sum of synthetic amounts, not an exposure or a loss.
15. Churn inputs are relabelled Telco fields: has_wallet = PhoneService, has_savings = MultipleLines, has_investment = InternetService is Fiber optic, monthly_revenue_aed = MonthlyCharges x 3.67, and tenure and contract type come straight from Telco. Model drivers therefore describe a Telco dataset, not neobank behaviour. churn_risk_score is a rule-based composite of tenure, revenue and adoption; no churn label or label-derived field is an input.
16. Churn performance (5-fold out-of-fold, threshold 0.50): AUC 0.8237 (folds 0.799-0.848); TN 4,718, FP 456, FN 999, TP 870; precision 65.6%, recall 46.5% of 1,869 actual churners. Average predicted probability is 26.6% against an observed churn rate of 26.54%.
17. KMeans uses the in-sample churn probability as one of four inputs (kept so segments did not change), so segments partly reflect the churn model; 76.2% of customers receive the Hibernating label.
18. LTV:CAC has two customer bases: 3.13x for KYC-completed customers (fct_cac_ltv) and 2.44x for all 50,000 (the basis of fct_segment_performance, whose profession and emirate ratios range from 2.25x to 2.55x). LTV is revenue to date, so the dashboards label it revenue-to-date : CAC.
19. Cohort retention is derived from synthetic tenure that is not consistent with signup month. Immature cells are blank, and the remaining values are illustrative rather than observed behaviour.
20. CRITICAL and HIGH tiers total 1,327 customers against 1,326 flagged. Tiers use the probability rounded to 2 decimals (50 or more); the flag uses the unrounded probability (above 0.50). The one customer in the gap carries AED 287.36 of monthly revenue.
21. Profession ratios (2.37x to 2.49x) are customer-weighted. A simple average of the four emirate averages gives different values.
22. Revenue-to-date : CAC ignores margin, servicing, funding and fraud costs, so it overstates unit economics.
23. Segmentation is exploratory and is not a headline finding.
24. The churn track is a separate proof of concept on adapted Telco data.
25. Calibration: across probability deciles, average predicted and observed churn differ by at most 3 percentage points (see MODEL_CARD.md).

---

## UAE Regulatory & Governance Context

The project references UAE regulatory concepts to show domain awareness. It does **not** claim UAE FinPay is a regulated institution or that the project is a compliance implementation. See **[COMPLIANCE.md](COMPLIANCE.md)** for the CBUAE AML/CFT/CPF and PDPL context.

---

## Reproducing the Project

1. Create a PostgreSQL 17 database `neobank_db` with schemas `raw` and `dbt_dev`.
2. Download the PaySim and IBM Telco Churn CSVs from Kaggle into a local `data/` folder (not committed).
3. Set the database password as an environment variable — credentials are never stored in the repo:
   ```powershell
   $env:NEOBANK_DB_PASSWORD = "<your-local-password>"
   ```
4. Run `pip install -r requirements.txt`, then `python prepare_data.py` to load the raw tables.
5. From `dbt_project/uae_finpay_neobank`, run `dbt run` and then `dbt test`, both with `--exclude fct_churn_predictions fct_anomaly_scores`.
6. Run the notebook to train the models and write `raw.ml_churn_predictions` and `raw.ml_anomaly_scores`.
7. Run `dbt run` again to build the two ML marts.
8. Open `uae_finpay_neobank_analytics.pbip` in Power BI Desktop.

---

## Project Structure

```text
uae-finpay-neobank-analytics/
|-- README.md
|-- COMPLIANCE.md
|-- data_dictionary.md
|-- LICENSE
|-- requirements.txt
|-- MODEL_CARD.md
|-- prepare_data.py                      # loads PaySim, synthetic onboarding and Telco data into the raw schema
|-- dashboards/                          # Power BI page screenshots (3 pages)
|-- charts/                              # ML charts from the AI notebook
|-- docs/lineage.png                     # dbt lineage graph
|-- notebooks/uae_finpay_neobank_ai_analytics.ipynb
|-- sql_analysis/neobank_data_validation.sql
|-- dbt_project/uae_finpay_neobank/      # dbt project: models/staging, models/marts (finance, product, risk)
|-- uae_finpay_neobank_analytics.pbix    # Power BI report (single file)
|-- uae_finpay_neobank_analytics.pbip    # Power BI project (source-control format)
|-- uae_finpay_neobank_analytics.Report/
`-- uae_finpay_neobank_analytics.SemanticModel/
```

## Documentation

| Document | Purpose |
|---|---|
| [Data Dictionary](data_dictionary.md) | Raw, ML and mart table definitions |
| [Model Card](MODEL_CARD.md) | Data, evaluation and limits of the three models |
| [Compliance & Regulatory Context](COMPLIANCE.md) | UAE regulatory and data-governance context |
| [Data Lineage](docs/lineage.png) | End-to-end architecture |
| [SQL Validation Suite](sql_analysis/neobank_data_validation.sql) | Data-quality, business-rule, reconciliation and README-figure checks against neobank_db |

---

## Portfolio Disclaimer

UAE FinPay is a fictional portfolio company. All customer, transaction and financial information is synthetic or adapted from public datasets. This project demonstrates financial analytics, data engineering, machine learning and business intelligence capability. It is **not** a production banking system, regulatory submission, financial product, fraud investigation system or compliance implementation.

---

## Contact

**Kunal Sharma** — [GitHub](https://github.com/KunalFinData) • [LinkedIn](https://www.linkedin.com/in/kunalsharma0425)

## Related Portfolio Projects

- **Project 1 — [Payment Analytics & Fraud Risk Intelligence Engine](https://github.com/KunalFinData/uae-finpay-fraud-risk-sql)**
- **Project 2 — [BNPL Default Risk Predictor & Expected Loss Model](https://github.com/KunalFinData/uae-finpay-bnpl-risk-python)**
- **Project 3 — Neobank Customer Analytics** (this repository)
- **Project 4 - [AML Transaction Monitoring & RegTech Compliance Engine](https://github.com/KunalFinData/uae-finpay-aml-regtech)**
