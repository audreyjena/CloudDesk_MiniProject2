# dbt Test Annotations

1. **unique — stg_accounts.account_id**: Each customer account must appear only once. A duplicate account key would duplicate joins into subscriptions, users, and tickets and inflate downstream metrics.
2. **not_null — stg_accounts.account_id**: Every account requires an identifier. A null key would prevent reliable relationships to the other source tables.
3. **accepted_values — stg_tickets.priority**: Ticket priority is standardized to low, medium, high, or urgent. Unexpected values would fragment priority reporting and SLA analysis.
4. **relationships — stg_tickets.account_id → stg_accounts.account_id**: Every ticket should belong to a valid account. Orphan tickets would produce missing company attributes and incomplete account-level support metrics.
5. **custom SQL — assert_ticket_close_logic**: Open tickets must not have a close timestamp, while closed/resolved tickets must have one. A failure would make ticket lifecycle and resolution-time calculations unreliable.
6. **custom SQL — assert_nonnegative_resolution_hours**: A ticket cannot close before it opens. A failure would indicate invalid timestamps and corrupt duration metrics.
