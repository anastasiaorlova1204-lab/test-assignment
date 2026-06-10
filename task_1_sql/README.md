Task 1 – Order Status Historization (SCD Type 2)

The stg_orders table contains only the latest version of each order.

The orders_history table is used to store status history. Each status change creates a new record. Previous versions are closed by setting 'valid_to' and 'is_current = false'.

Assumptions:
updated_at is the timestamp of the latest status update.
stg_orders contains the latest snapshot from the source system.
