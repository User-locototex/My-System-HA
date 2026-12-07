// Conectar al PRIMARY usando: mongosh "mongodb://127.0.0.1:27117,127.0.0.1:27118,127.0.0.1:27119/?replicaSet=mypeRS" --file mongodb/replica/03_demostrar_replicacion.js
const admin=db.getSiblingDB('admin');
const status=admin.runCommand({replSetGetStatus:1});
if(status.ok!==1) throw new Error('Replica set aun no listo');
printjson(status.members.map(m=>({nodo:m.name,estado:m.stateStr,optime:m.optimeDate})));
if(!status.members.some(m=>m.stateStr==='SECONDARY')) throw new Error('No se ha detectado SECONDARY. No se demuestra replicacion.');
const m=db.getSiblingDB('mype_marketing_ai');
const marker={origen:'primary',descripcion:'Evidencia de replicacion local',creado:new Date()};
m.pruebas_replica.updateOne({_id:'prueba_replica_2026'},{$set:marker},{upsert:true});
print('Marca insertada en el primary; consultar luego manualmente el secundario.');
