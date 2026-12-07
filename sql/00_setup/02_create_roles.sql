
-- ============================================================
-- Roles and access for banking
-- Run once, connected to the banking database
-- (CREATE ROLE does not support IF NOT EXISTS)
-- Roles are shared by all databases on the server,
-- so every role here starts with "banking_"
-- ============================================================

-- ---------- Reset (only when rerunning this script) ----------
-- Uncomment, run once, then comment again.
-- DROP OWNED BY banking_analyst_ana, banking_analyst, banking_etl;
-- DROP ROLE IF EXISTS banking_analyst_ana, banking_analyst, banking_etl;

-- ---------- Pipeline role ----------
-- Login role used by the Python pipeline
-- (the real password is set locally with ALTER ROLE, never in this file)
CREATE USER banking_etl WITH PASSWORD 'change_me' NOSUPERUSER;

-- Can see and create tables in all four layers
GRANT USAGE, CREATE ON SCHEMA raw, staging, core, mart TO banking_etl;

-- ---------- Analyst roles ----------
-- Group role for analysts: no login, holds the permissions
CREATE ROLE banking_analyst NOLOGIN;

-- Analysts can see objects in mart only
GRANT USAGE ON SCHEMA mart TO banking_analyst;

-- Read access to tables that already exist in mart
GRANT SELECT ON ALL TABLES IN SCHEMA mart TO banking_analyst;

-- Read access to tables that banking_etl creates in mart in the future
ALTER DEFAULT PRIVILEGES
    FOR ROLE banking_etl
    IN SCHEMA mart
    GRANT SELECT ON TABLES TO banking_analyst;

-- Login user for one analyst (the real password is set locally)
CREATE USER banking_analyst_ana WITH PASSWORD 'change_me';

-- banking_analyst_ana inherits the banking_analyst permissions
GRANT banking_analyst TO banking_analyst_ana;

-- ---------- Verification ----------
-- Expected: 2 rows (banking_analyst cannot log in, banking_analyst_ana can)
SELECT rolname, rolcanlogin FROM pg_roles WHERE rolname LIKE 'banking_analyst%';

-- Expected: true for login, false for superuser
SELECT rolname, rolcanlogin, rolsuper FROM pg_roles WHERE rolname = 'banking_etl';

-- Expected: true, true
SELECT has_schema_privilege('banking_etl', 'raw', 'CREATE'),
       has_schema_privilege('banking_etl', 'mart', 'CREATE');

-- Expected: true for mart, false for staging
SELECT has_schema_privilege('banking_analyst', 'mart', 'USAGE'),
       has_schema_privilege('banking_analyst', 'staging', 'USAGE');


	   SELECT defaclrole::regrole, defaclnamespace::regnamespace, defaclacl
FROM pg_default_acl;