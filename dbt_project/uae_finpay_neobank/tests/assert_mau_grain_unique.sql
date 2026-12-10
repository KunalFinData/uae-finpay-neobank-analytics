select transaction_month, emirate, count(*) as n
from {{ ref('fct_mau_arpu') }}
group by transaction_month, emirate
having count(*) > 1