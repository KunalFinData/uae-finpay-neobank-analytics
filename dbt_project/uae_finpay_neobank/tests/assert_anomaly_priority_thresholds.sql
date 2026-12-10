-- Fails if the priority tier disagrees with the AED 5,000 and 10,000 amount thresholds
select transaction_id, is_anomaly, amount_aed, anomaly_priority
from {{ ref('fct_anomaly_scores') }}
where (is_anomaly = 0 and anomaly_priority <> 'NORMAL')
   or (is_anomaly = 1 and amount_aed >= 10000 and anomaly_priority <> 'HIGH_PRIORITY')
   or (is_anomaly = 1 and amount_aed >= 5000 and amount_aed < 10000 and anomaly_priority <> 'MEDIUM_PRIORITY')
   or (is_anomaly = 1 and amount_aed < 5000 and anomaly_priority <> 'LOW_PRIORITY')