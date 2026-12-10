select emirate, total_signups, completed_kyc, made_first_transaction
from {{ ref('fct_onboarding_funnel') }}
where completed_kyc > total_signups
   or made_first_transaction > completed_kyc