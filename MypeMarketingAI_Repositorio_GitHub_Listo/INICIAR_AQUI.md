# MypeMarketing AI — Sistema de Bases de Datos (avance 2)

Proyecto **exclusivamente de bases de datos**, sin interfaz web ni servidor de aplicación. Compatible con Windows 10 si tienes los clientes/motores instalados. Diseñado para **entornos nuevos de laboratorio**. Se conserva la estructura relacional de nueve entidades, con una columna `id_integrante` para justificar 100 campañas ficticias por cada uno de los cinco integrantes.

**Contenido**: PostgreSQL (9 tablas) · Oracle (9 tablas) · MongoDB (5 colecciones) · Cassandra (5 tablas) · fragmentación horizontal lógica en PostgreSQL · replica set de 3 nodos locales MongoDB · roles de seguridad · pruebas de integridad y consultas · copias y restauración.

**Estado de las pruebas**: se verificaron estáticamente archivos, cantidades de datos y sintaxis JS; **no se validó la ejecución en los cuatro motores**. Debes correrlos y recopilar capturas reales. **Los 4 motores son implementaciones/demostraciones académicas independientes, no un SaaS ni un cluster entre motores**.

## Estructura de carpetas

- `postgresql/`: `00_bootstrap.sql`, `install.sql` (que carga esquema/500 registros/permisos), `04_verify.sql`, `05_integrity_tests.sql`, `07_backup.ps1`, `08_restore.ps1`.
- `oracle/`: `00_bootstrap.sql`, `install.sql`, verificaciones y `backups/` para Oracle Data Pump.
- `mongodb/`: `01_modelo.js`, `02_seed_500.js`, `03_consultas.js`, `07_validacion.js`, `04_usuarios.js`, `replica/`, `10_backup.ps1`, `11_restore.ps1`.
- `cassandra/`: `01_schema.cql`, `02_seed_500.cql`, `03_consultas.cql`, `04_roles.cql`, `backups_scripts/`.
- `fragmentacion/`: fragmentos F0/F1 por `id_negocio` y comprobación de reconstrucción; son **vistas**, no sharding físico.
- `diagramas/`: imágenes y fuentes editables del modelado; no contienen interfaz de aplicación.

## Antes de ejecutar

Abrir PowerShell en esta carpeta y ejecutar `./00_comprobar_herramientas.ps1`. La comprobación **solo detecta clientes en PATH, no instala ni arranca servicios**. Si `psql`, `sqlplus`, `mongosh` o `cqlsh` no aparecen, añade sus rutas o instala los clientes correspondientes. Para MongoDB backups también necesita `mongodump` y `mongorestore`; el replica set necesita `mongod`.

**Cuidado:** no ejecutar sobre datos reales ni reejecutar semillas en bases ya cargadas. No hay rutina automática para borrar datos o limpiar roles. Mantén las contraseñas fuera de los archivos y de las capturas.

## 1 — PostgreSQL (desde PowerShell, como postgres)

```powershell
psql -X -h localhost -U postgres -d postgres -f postgresql/00_bootstrap.sql
psql -X -h localhost -U postgres -d mype_marketing_ai -f postgresql/install.sql
psql -X -h localhost -U postgres -d mype_marketing_ai -f postgresql/04_verify.sql
psql -X -h localhost -U postgres -d mype_marketing_ai -f postgresql/05_integrity_tests.sql
psql -X -h localhost -U postgres -d mype_marketing_ai -f fragmentacion/02_crear_vistas_logicas.sql
psql -X -h localhost -U postgres -d mype_marketing_ai -f fragmentacion/03_verificar_fragmentos.sql
```

El primer comando debe ejecutarse sobre un clúster nuevo que no contenga los roles/base con esos nombres. `install.sql` se ejecuta **una sola vez**. Para cuentas de laboratorio, abrir `psql -X -h localhost -U postgres -d mype_marketing_ai`, usar `\password admin_mype`, `\password marketing_mype`, `\password consulta_mype` y `\q`. Las pruebas de permiso están descritas en los comentarios del proyecto original. Los fragmentos son **vistas por paridad**, no bases físicamente fragmentadas.

## 2 — Oracle (desde SQL*Plus)

```sql
CONNECT system@localhost:1521/XEPDB1
SHOW CON_NAME
@oracle/00_bootstrap.sql
CONNECT mype_owner@localhost:1521/XEPDB1
@oracle/install.sql
@oracle/04_verify.sql
@oracle/05_integrity_tests.sql
```

Usar una PDB (por ejemplo XEPDB1), NO `CDB$ROOT`. Los archivos incluyen creación de usuarios sin claves predefinidas y los scripts de Data Pump están en `oracle/backups/`. Si se usa otra PDB, cambiar la cadena de conexión. Oracle no necesita Docker para esta instalación si se utiliza un servidor propio.

## 3 — MongoDB (PowerShell, servidor ya en marcha)

```powershell
mongosh --file mongodb/01_modelo.js
mongosh --file mongodb/02_seed_500.js
mongosh --file mongodb/03_consultas.js
mongosh --file mongodb/07_validacion.js
```

`02_seed_500.js` exige colecciones vacías y crea 10 MYPES, 30 usuarios y 500 filas en cada colección operativa. Para roles reales se requiere autenticación habilitada y sesión de administrador: ver `mongodb/04_usuarios.js`; no está habilitada por el simple hecho de crear roles.

Para replicación asíncrona local, ver `mongodb/replica/README.md` y ejecutar 3 nodos aislados vinculados a `127.0.0.1` con el script `01_iniciar_tres_nodos.ps1`. **No exponer estos nodos sin autenticación a ninguna red**. Para copia/recuperación usar `mongodb/10_backup.ps1` y `mongodb/11_restore.ps1`, restaurando en una base distinta.

## 4 — Cassandra (PowerShell, servidor ya en marcha)

```powershell
cqlsh -f cassandra/01_schema.cql
cqlsh -f cassandra/02_seed_500.cql
cqlsh -f cassandra/03_consultas.cql
```

Cinco tablas optimizadas por acceso; 500 campañas, publicaciones y resultados de ejemplo. No se admiten JOIN ni consultas arbitrarias como en PostgreSQL. Para permisos reales configurar `PasswordAuthenticator` y `CassandraAuthorizer` y después usar `cassandra/04_roles.cql`. Sus ejemplos de cuentas están comentados: establece tus propias claves en una sesión administrativa segura. Cassandra `MODIFY` también autoriza eliminación. Ver `cassandra/backups_scripts/` para exportación CSV/restore de laboratorio y `nodetool snapshot` para respaldo físico.

## Validación esperada

| Motor | Datos en la semilla |
|---|---|
| PostgreSQL | 3 roles, 10 negocios, 30 usuarios y 500 filas para cada una de las 6 tablas operativas; 100 campañas por integrante |
| Oracle | Igual a PostgreSQL |
| MongoDB | 10 negocios, 30 usuarios, 500 campañas, 500 publicaciones, 500 resultados; 100 campañas por integrante |
| Cassandra | 10 negocios, 30 usuarios, 500 campañas, 500 publicaciones, 500 resultados |

Los resultados de replicación, permisos y recuperación deben documentarse solo si se obtienen realmente. Las credenciales del motor no deben copiarse dentro de este proyecto. Son datos ficticios, no usuarios/clientes reales.
