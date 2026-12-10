select transaction_id, amount_aed
from {{ ref('stg_transactions') }}
where amount_aed <= 0