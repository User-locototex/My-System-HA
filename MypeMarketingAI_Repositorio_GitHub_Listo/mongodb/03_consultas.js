(function () {
// Consultas reales y preguntas de negocio que resuelven. Datos ficticios.
const mdb = db.getSiblingDB('mype_marketing_ai');
print('P1: ¿Cuántas campañas gestiona cada MYPE?');
printjson(mdb.campanas.aggregate([
  {$group:{_id:'$id_negocio',campanas:{$sum:1},presupuesto_total:{$sum:'$presupuesto'}}},
  {$sort:{_id:1}}
]).toArray());
print('P2: ¿Qué campañas tienen mayor CTR?');
printjson(mdb.campanas.aggregate([
  {$lookup:{from:'resultados_diarios',localField:'_id',foreignField:'id_campana',as:'metricas'}},
  {$unwind:'$metricas'}, {$match:{'metricas.impresiones':{$gt:0}}},
  {$project:{_id:1,nombre:1,id_negocio:1,
    ctr:{$round:[{$multiply:[{$divide:['$metricas.clics','$metricas.impresiones']},100]},2]}}},
  {$sort:{ctr:-1}},{$limit:10}
]).toArray());
print('P3: ¿Qué MYPES tienen mayores ingresos registrados?');
printjson(mdb.campanas.aggregate([
  {$lookup:{from:'resultados_diarios',localField:'_id',foreignField:'id_campana',as:'metricas'}},
  {$unwind:'$metricas'},{$group:{_id:'$id_negocio',ingresos:{$sum:'$metricas.monto_ventas'},
    gasto:{$sum:'$metricas.gasto_real'},ventas:{$sum:'$metricas.ventas'}}},
  {$sort:{ingresos:-1}},{$limit:10}
]).toArray());
print('P4: ¿Qué publicaciones se programaron por plataforma?');
printjson(mdb.publicaciones.aggregate([
  {$group:{_id:'$plataforma',cantidad:{$sum:1}}},{$sort:{_id:1}}
]).toArray());

})();
