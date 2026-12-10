select cohort_month
from {{ ref('fct_cohort_retention') }}
where retained_m1 < retained_m2
   or retained_m2 < retained_m3
   or retained_m3 < retained_m6
   or retained_m6 < retained_m12
   or retained_m1 > cohort_size