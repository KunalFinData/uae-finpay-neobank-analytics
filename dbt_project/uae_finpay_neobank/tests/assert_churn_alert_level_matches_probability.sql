-- Fails if an alert tier disagrees with the probability bands (0.01 tolerance for 2dp rounding)
select customer_id, churn_probability_pct, churn_alert_level
from {{ ref('fct_churn_predictions') }}
where (churn_alert_level = 'CRITICAL' and churn_probability_pct < 69.99)
   or (churn_alert_level = 'HIGH' and (churn_probability_pct < 49.99 or churn_probability_pct >= 70.01))
   or (churn_alert_level = 'MEDIUM' and (churn_probability_pct < 29.99 or churn_probability_pct >= 50.01))
   or (churn_alert_level = 'LOW' and churn_probability_pct >= 30.01)