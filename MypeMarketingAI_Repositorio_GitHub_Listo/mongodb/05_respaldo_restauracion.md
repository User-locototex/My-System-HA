# MongoDB — Respaldo y prueba real de restauración

Prerequisito: `mongodump` y `mongorestore` instalados y disponibles en PATH. Usar cuenta autorizada. Ejemplo de **laboratorio sin autenticación**:

```powershell
mkdir backups -ErrorAction SilentlyContinue
mongodump --db=mype_marketing_ai --archive=backups/mype_mongo.archive.gz --gzip
mongorestore --archive=backups/mype_mongo.archive.gz --gzip --nsFrom='mype_marketing_ai.*' --nsTo='mype_marketing_restore.*'
```

Esto preserva la base de origen si la base de destino está vacía y el comando se mantiene sin `--drop`. **Nunca usar `--drop` sobre producción**. No se incluyen cuentas de usuarios del motor en el dump de una base de negocio; recrear permisos en destino según política.

**Con autenticación:** añadir `--username USUARIO --authenticationDatabase admin` y dejar que la herramienta solicite la clave de forma interactiva (verificar conducta de su versión); no escribir secretos en scripts ni capturas.

Después:

```javascript
// En mongosh
const origen=db.getSiblingDB('mype_marketing_ai');
const destino=db.getSiblingDB('mype_marketing_restore');
['negocios','usuarios','campanas','publicaciones','resultados_diarios'].forEach(n=>print(n+' '+origen.getCollection(n).countDocuments({})+' / '+destino.getCollection(n).countDocuments({})));
```

Anotar fecha, versión de Database Tools, hashes del archivo, logs, duración, conteos y error si lo hubo. Se requiere ejecutar y aportar capturas para afirmar **100%** de respaldos/restore.

Fuentes: https://www.mongodb.com/docs/database-tools/mongodump/ y https://www.mongodb.com/docs/database-tools/mongorestore/
