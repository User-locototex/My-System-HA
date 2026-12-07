WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
-- Ejecutar como MYPE_OWNER dentro de la PDB.
@@01_schema.sql
@@02_seed_500.sql
@@03_permissions.sql
