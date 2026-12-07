\set ON_ERROR_STOP on
-- Ejecutar con postgres conectado a mype_marketing_ai DESPUES del bootstrap
SET ROLE mype_owner;
\ir 01_schema.sql
\ir 02_seed_500.sql
\ir 03_permissions.sql
RESET ROLE;
