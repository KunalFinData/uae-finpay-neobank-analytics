-- Fails if the CAC/LTV mart does not reconcile to KYC-completed customers in staging
with mart as (
    select sum(customer_count) as mart_n, sum(total_ltv_aed) as mart_ltv, sum(total_cac_aed) as mart_cac
    from {{ ref('fct_cac_ltv') }}
),
stg as (
    select count(*) as stg_n, sum(ltv_aed) as stg_ltv, sum(cac_aed) as stg_cac
    from {{ ref('stg_customers') }}
    where kyc_completed = 1
)
select mart.mart_n, stg.stg_n, mart.mart_ltv, stg.stg_ltv, mart.mart_cac, stg.stg_cac
from mart cross join stg
where mart.mart_n <> stg.stg_n
   or abs(mart.mart_ltv - stg.stg_ltv) > 5
   or abs(mart.mart_cac - stg.stg_cac) > 5