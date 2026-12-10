select emirate, acquisition_channel, profession, count(*) as n
from {{ ref('fct_cac_ltv') }}
group by emirate, acquisition_channel, profession
having count(*) > 1