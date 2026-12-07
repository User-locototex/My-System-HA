// mongosh "mongodb://localhost:27117/?directConnection=true" --file mongodb/replica/02_iniciar_replset.js
const admin=db.getSiblingDB('admin');
const st=admin.runCommand({replSetGetStatus:1});
if(st.ok===1){
 print('Replica set ya inicializado');
 printjson(st.members.map(x=>({name:x.name,estado:x.stateStr})));
}else{
 print('Inicializando replica set mypeRS en localhost');
 const init=admin.runCommand({replSetInitiate:{_id:'mypeRS',members:[
 {_id:0,host:'localhost:27117'},
 {_id:1,host:'localhost:27118'},
 {_id:2,host:'localhost:27119'}
 ]}});
 printjson(init);
 if(init.ok!==1) throw new Error('No se pudo iniciar replica set; revisar logs y puertos');
}
