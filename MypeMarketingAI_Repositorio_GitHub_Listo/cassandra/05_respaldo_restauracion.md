# Cassandra — Snapshots y restauración de laboratorio

1. Confirmar `nodetool status`, versión de nodo y `SELECT ...` antes del respaldo.
2. `nodetool snapshot -t mype_20261115 mype_marketing_ai` en **cada nodo que almacene réplicas**; comprobar las carpetas `snapshots/mype_20261115/` y sus SSTables.
3. Copiar el snapshot (incluidos archivos `schema.cql` cuando aplique) **fuera de los directorios de datos y fuera del nodo**. Registrar nombre, fecha, bytes y hash.
4. Restaurar solamente en entorno aislado **con la misma versión/esquema compatible**, usando procedimiento documentado por Cassandra (recrear el esquema y copiar SSTables al directorio correspondiente; cargar con `nodetool refresh mype_marketing_ai <tabla>`; o emplear `sstableloader` en otra topología). Las rutas físicas dependen de la instalación, por eso NO hay un script que borre/reemplace los archivos en disco.
5. Validar tablas por consultas de partición, cantidad de campañas y datos seleccionados antes/después. Capturar logs reales. Un snapshot por sí solo no cumple la prueba de restauración.

**Atención:** los snapshots locales no sustituyen un backup externo y en clúster distribuido deben recuperarse las réplicas apropiadas. Si falta un ensayo de restauración, marcar *pendiente*, no *aprobado*.

Fuentes: https://cassandra.apache.org/doc/stable/cassandra/managing/operating/backups.html y https://cassandra.apache.org/doc/latest/cassandra/managing/tools/nodetool/refresh.html
