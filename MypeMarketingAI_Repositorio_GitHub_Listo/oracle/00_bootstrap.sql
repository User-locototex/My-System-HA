WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET VERIFY OFF
SET ECHO OFF
-- Ejecutar con SYSTEM conectado a la PDB, NUNCA CDB$ROOT.
ACCEPT owner_pwd CHAR PROMPT 'Clave de MYPE_OWNER: ' HIDE
ACCEPT admin_pwd CHAR PROMPT 'Clave de ADMIN_MYPE: ' HIDE
ACCEPT marketing_pwd CHAR PROMPT 'Clave de MARKETING_MYPE: ' HIDE
ACCEPT consulta_pwd CHAR PROMPT 'Clave de CONSULTA_MYPE: ' HIDE
CREATE USER mype_owner IDENTIFIED BY "&owner_pwd" DEFAULT TABLESPACE users QUOTA 200M ON users;
CREATE USER admin_mype IDENTIFIED BY "&admin_pwd";
CREATE USER marketing_mype IDENTIFIED BY "&marketing_pwd";
CREATE USER consulta_mype IDENTIFIED BY "&consulta_pwd";
CREATE ROLE mype_admin;
CREATE ROLE mype_marketing;
CREATE ROLE mype_consulta;
GRANT CREATE SESSION,CREATE TABLE,CREATE VIEW TO mype_owner;
GRANT CREATE SESSION TO admin_mype,marketing_mype,consulta_mype;
GRANT mype_admin TO admin_mype;
GRANT mype_marketing TO marketing_mype;
GRANT mype_consulta TO consulta_mype;
UNDEFINE owner_pwd
UNDEFINE admin_pwd
UNDEFINE marketing_pwd
UNDEFINE consulta_pwd
