-- Fails if revenue at risk is not exactly monthly revenue for flagged customers and zero for the rest
select customer_id, predicted_churn_flag, monthly_revenue_aed, revenue_at_risk_aed
from {{ ref('fct_churn_predictions') }}
where (predicted_churn_flag = 1 and revenue_at_risk_aed <> monthly_revenue_aed)
   or (predicted_churn_flag = 0 and revenue_at_risk_aed <> 0)