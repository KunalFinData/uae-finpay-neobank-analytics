# Model Card - UAE FinPay Neobank Analytics

Fictional company; synthetic or adapted public data. Portfolio use only.

## Churn (Logistic Regression)
- Data: 7,043 Telco-adapted customers, 1,869 churners. The label has no time horizon.
- Features: tenure, monthly revenue, wallet, savings, investment, adoption count, rule-based risk score.
- Evaluation (5-fold out-of-fold, threshold 0.50): AUC 0.8237; precision 65.6%; recall 46.5%.
- Confusion matrix: TN 4,718, FP 456, FN 999, TP 870.
- Use: rank customers for retention outreach. Not validated out of time.

## Segmentation (KMeans, k=3)
- Inputs: tenure, revenue, adoption, in-sample churn probability.
- Output: two labels, Hibernating (5,366) and New Customers (1,677). Weak differentiation.

## Large-Transaction Review Queue (Isolation Forest)
- Input: amount only. The fraud label is not an input.
- Output: 4,994 of 99,990 transactions; smallest flag AED 2,528,056 (synthetic scale).
- Use: size-based review, not fraud detection.

## Calibration (out-of-fold, by probability decile)

| Decile | Customers | Predicted % | Observed % |
|---|---|---|---|
| 1 | 705 | 1.7 | 1.6 |
| 2 | 705 | 3.9 | 3.5 |
| 3 | 705 | 7.5 | 6.8 |
| 4 | 704 | 12.4 | 11.6 |
| 5 | 704 | 16.8 | 16.2 |
| 6 | 704 | 22.4 | 24.6 |
| 7 | 704 | 29.1 | 32.5 |
| 8 | 704 | 39.7 | 39.6 |
| 9 | 704 | 57.1 | 54.1 |
| 10 | 704 | 74.9 | 74.9 |

## Threshold sensitivity (sensitivity only; the headline threshold stays 0.50)

Uses the probability rounded to 2 decimals, so the 50 row differs from the headline flag by one customer.

| Threshold % | Flagged | Precision % | Recall % |
|---|---|---|---|
| 30 | 2395 | 54.4 | 69.8 |
| 40 | 1728 | 59.7 | 55.2 |
| 50 | 1327 | 65.6 | 46.5 |
| 60 | 905 | 71.8 | 34.8 |
| 70 | 600 | 77.2 | 24.8 |

## Limits
- Out-of-time validation is not possible: the Telco data has no dates.
- The churn track is a separate Telco proof of concept.
- Revenue-to-date : CAC ignores margin, servicing, funding and fraud costs.
- Profession ratios are customer-weighted, not an average of emirate averages.
