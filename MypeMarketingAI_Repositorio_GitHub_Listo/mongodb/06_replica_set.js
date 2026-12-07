(function () {
// DEMO: ejecutar SOLO en nodo mongo1 previamente desplegado con --replSet rs0.
// Cambiar hostnames según su propia red. NO configura nodos ni seguridad interna.
// Si MongoDB ya tiene una configuración de replicación, NO volver a ejecutar.
if (typeof rs === 'undefined') throw new Error('Ejecutar dentro de mongosh en un nodo MongoDB.');
print('Estado actual (si ya existe):');
try { printjson(rs.status()); } catch(e) { print('Replica set no inicializado: '+e.message); }
// Luego, solo si el despliegue nuevo está listo, ejecutar manualmente:
// rs.initiate({_id:'rs0',members:[
//  {_id:0,host:'mongo1:27017'},
//  {_id:1,host:'mongo2:27017'},
//  {_id:2,host:'mongo3:27017'}
// ]});
// Después: rs.status(); rs.printSecondaryReplicationInfo();
// Escritura en PRIMARY -> consulta con readPreference secondary (tener en cuenta retraso asíncrono).

})();
