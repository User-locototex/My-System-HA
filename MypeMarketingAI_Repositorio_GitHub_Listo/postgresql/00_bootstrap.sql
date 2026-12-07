\set ON_ERROR_STOP on
-- Ejecutar con psql -U postgres -d postgres en instancia academica nueva.
CREATE ROLE mype_owner NOLOGIN;
CREATE ROLE mype_admin NOLOGIN;
CREATE ROLE mype_marketing NOLOGIN;
CREATE ROLE mype_consulta NOLOGIN;
CREATE ROLE admin_mype LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE marketing_mype LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE consulta_mype LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
GRANT mype_admin TO admin_mype;
GRANT mype_marketing TO marketing_mype;
GRANT mype_consulta TO consulta_mype;
CREATE DATABASE mype_marketing_ai OWNER mype_owner;
\connect mype_marketing_ai
REVOKE ALL ON DATABASE mype_marketing_ai FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT CONNECT ON DATABASE mype_marketing_ai TO mype_admin,mype_marketing,mype_consulta;
CREATE SCHEMA mype AUTHORIZATION mype_owner;
-- Asignar las claves de forma interactiva con \password para las tres cuentas.
