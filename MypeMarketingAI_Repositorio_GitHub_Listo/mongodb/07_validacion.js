(function(){
const d=db.getSiblingDB('mype_marketing_ai');
const expected={negocios:10,usuarios:30,campanas:500,publicaciones:500,resultados_diarios:500};
for(const [name,count] of Object.entries(expected)){
  const actual=d.getCollection(name).countDocuments({});
  print(`${name}: ${actual} (esperado ${count})`);
  if(actual!==count) throw new Error(`Diferencia en ${name}`);
}
const groups=d.campanas.aggregate([{$group:{_id:'$id_integrante',n:{$sum:1}}},{$sort:{_id:1}}]).toArray();
if(groups.length!==5||groups.some(g=>g.n!==100)) throw new Error('No hay 100 campanas por integrante');
printjson(groups);
print('OK: conteos y cuotas de integrantes en MongoDB');
})();
