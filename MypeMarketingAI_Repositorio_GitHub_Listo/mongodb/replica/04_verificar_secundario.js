// mongosh "mongodb://127.0.0.1:27118/?directConnection=true&readPreference=secondary" --file mongodb/replica/04_verificar_secundario.js
const admin=db.getSiblingDB('admin');
const hello=admin.runCommand({hello:1});
if(!hello.secondary) throw new Error('No conectado a un SECONDARY; revisar miembro del set');
const m=db.getSiblingDB('mype_marketing_ai');
const x=m.pruebas_replica.findOne({_id:'prueba_replica_2026'});
if(!x) throw new Error('Aun no replicado: repetir lectura en un momento; no inventar resultado');
print('OK: lectura de la misma marca desde SECONDARY');printjson(x);
