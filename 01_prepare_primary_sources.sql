-- Run on PRIMARY as APP_OWNER/source owner.
-- Adjust source table and columns to your environment.
CREATE MATERIALIZED VIEW LOG ON SALES
  WITH PRIMARY KEY, ROWID
  INCLUDING NEW VALUES;

SELECT MASTER, LOG_TABLE, PRIMARY_KEY, ROWIDS
FROM USER_MVIEW_LOGS
WHERE MASTER = 'SALES';

-- Grant minimum required read access to the account used by the standby DB link.
GRANT SELECT ON SALES TO YOUR_PRIMARY_READ_USER;
