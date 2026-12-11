# Architecture

Primary database: APP_OWNER.SALES source table and materialized view log.
Logical standby: reporting schema, materialized view, refresh procedure, Scheduler job, audit table.
DB link: read-only connection from standby reporting schema to primary.

Data flow:
Primary SALES table -> primary MV log -> DB link -> standby MV_SALES_REPORT -> Scheduler fast refresh -> freshness/performance validation.

Fast refresh is not guaranteed for every query. Check Oracle fast-refresh restrictions and validate the exact MV query and log definition (for example with DBMS_MVIEW.EXPLAIN_MVIEW). Confirm SQL Apply health and the appropriateness of querying primary directly from the logical standby.
