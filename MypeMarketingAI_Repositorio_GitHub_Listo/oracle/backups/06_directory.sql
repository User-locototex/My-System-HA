WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET VERIFY OFF
-- Ejecutar SYSTEM en XEPDB1. Carpeta fisica debe existir y ser escribible por el servicio Oracle.
ACCEPT backup_path CHAR PROMPT 'Carpeta absoluta EN SERVIDOR Oracle: '
CREATE DIRECTORY mype_backup_dir AS '&backup_path';
GRANT READ,WRITE ON DIRECTORY mype_backup_dir TO mype_owner;
UNDEFINE backup_path
