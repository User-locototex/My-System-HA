# Backup y restore Cassandra

Laboratorio: `python cassandra/backups_scripts/backup_logico.py` exporta **5 tablas** con `cqlsh COPY TO` y conserva `.csv` + log. Después, `python cassandra/backups_scripts/restore_logico.py backups/cassandra/CARPETA_FECHA` recrea un **keyspace de ensayo** `mype_marketing_restore` si no existe y ejecuta COPY FROM. Confirmar el resultado en el log; `COPY` puede reportar fallas parciales de filas sin que el cliente falle. Comparar `SELECT COUNT(*)` por tabla: 10, 30, 500, 500, 500. No pasar una carpeta con datos que ya existan en el destino.

Adicionalmente ejecutar `nodetool snapshot -t avance2_mype mype_marketing_ai` para un snapshot SSTable **físico**, pero no tratar los CSV como snapshots. Para restaurar SSTables se requieren nodetool refresh o sstableloader y un procedimiento apropiado al clúster. Fuente: https://cassandra.apache.org/doc/latest/cassandra/managing/operating/backups.html

Credenciales: habilitar PasswordAuthenticator + CassandraAuthorizer con supervisión del DBA; no incluir claves en archivos ni capturas. `cqlsh` puede leer credenciales de su configuración local con permisos restringidos.
