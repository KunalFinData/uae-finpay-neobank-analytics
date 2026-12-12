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
