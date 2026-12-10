select transaction_month, emirate, sum(channel_share_pct) as total_share
from {{ ref('fct_wallet_adoption') }}
group by transaction_month, emirate
having abs(sum(channel_share_pct) - 100) > 0.1