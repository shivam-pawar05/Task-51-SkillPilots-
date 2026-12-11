# Data Guard – Logical Standby Reporting

Educational Oracle project: create reporting objects on a logical standby, read primary data through a DB link, refresh materialized views on a schedule, and validate freshness/performance.

## Run order
1. Review docs/architecture.md.
2. On PRIMARY as source owner: run sql/primary/01_prepare_primary_sources.sql.
3. On LOGICAL STANDBY as reporting schema, run:
   - sql/standby/01_create_db_link.sql
   - sql/standby/02_create_reporting_mviews.sql
   - sql/standby/03_schedule_refresh.sql
4. Test manually, then enable the Scheduler job.
5. Run sql/standby/04_validate_reporting.sql.

## Replace placeholders
Change APP_OWNER.SALES, TNS alias, primary read user, password, and column names for your environment. Use a least-privilege read-only primary account. Never commit real credentials.

## Requirements and cautions
Oracle Data Guard Logical Standby with healthy SQL Apply, Oracle Scheduler, network connectivity, and required privileges. Materialized view fast refresh depends on query eligibility and a suitable materialized view log on the PRIMARY master table. Test with a non-production database and DBA approval. The sample refresh interval is 15 minutes. A direct DB link to primary adds network and primary workload dependencies; confirm this architecture with your DBA.
