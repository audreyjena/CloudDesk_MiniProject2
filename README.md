# CloudDesk Mini Project 2 — Snowflake dbt Project

This project is configured for Snowflake dbt Projects using:
- database: ALY6600_MP2
- raw schema: PUBLIC
- warehouse: COMPUTE_WH
- role: ACCOUNTADMIN

Run in this order:
1. `dbt run`
2. `dbt test`
3. `dbt snapshot`

Required layers:
- staging: stg_accounts, stg_subscriptions, stg_users, stg_tickets
- intermediate: int_tickets_enriched
- marts: dim_account, fct_tickets
- snapshot: subscriptions_snapshot
