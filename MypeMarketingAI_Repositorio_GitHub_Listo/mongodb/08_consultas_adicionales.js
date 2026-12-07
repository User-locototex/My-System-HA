(function(){
const m=db.getSiblingDB('mype_marketing_ai');
print('P5: ¿Cuáles son las campañas con mayor ROAS, incluyendo gasto cero?');
printjson(m.campanas.aggregate([
 {$lookup:{from:'resultados_diarios',localField:'_id',foreignField:'id_campana',as:'m'}},
 {$unwind:'$m'},{$project:{_id:1,nombre:1,id_negocio:1,ingresos:'$m.monto_ventas',gasto:'$m.gasto_real',
 roas:{$cond:[{$gt:['$m.gasto_real',0]},{$round:[{$divide:['$m.monto_ventas','$m.gasto_real']},2]},null]}}},
 {$sort:{roas:-1}},{$limit:15}
]).toArray());
print('P6: ¿Qué porcentaje de campañas pertenece a cada integrante?');
printjson(m.campanas.aggregate([
 {$group:{_id:'$id_integrante',campanas:{$sum:1}}},
 {$addFields:{porcentaje:{$multiply:[{$divide:['$campanas',500]},100]}}},
 {$sort:{_id:1}}
]).toArray());
print('P7: ¿Cuántas ventas e ingresos se registraron por plataforma?');
printjson(m.publicaciones.aggregate([
 {$lookup:{from:'resultados_diarios',localField:'id_campana',foreignField:'id_campana',as:'resultados'}},
 {$unwind:'$resultados'},
 {$group:{_id:'$plataforma',publicaciones:{$sum:1},ventas:{$sum:'$resultados.ventas'},ingresos:{$sum:'$resultados.monto_ventas'}}},
 {$sort:{_id:1}}
]).toArray());
// Nota: esta asociacion plataforma->metricas es valida solo para la semilla (1 publicacion/campana).
})();
