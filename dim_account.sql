{{ config(materialized='table') }}

select
    account_id,
    company_name,
    industry,
    region,
    signup_date,
    updated_at
from {{ ref('stg_accounts') }}
