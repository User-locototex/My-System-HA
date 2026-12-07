(function(){
// 5 colecciones = 55.6% de las 9 entidades relacionales; un modelo NoSQL orientado a casos de uso.
const m=db.getSiblingDB('mype_marketing_ai');
const defs={
 negocios:{required:['_id','nombre_comercial','ruc','rubro'],properties:{_id:{bsonType:'int'},nombre_comercial:{bsonType:'string'},ruc:{bsonType:'string'},rubro:{bsonType:'string'}}},
 usuarios:{required:['_id','id_negocio','nombre','rol','estado'],properties:{_id:{bsonType:'int'},id_negocio:{bsonType:'int'},nombre:{bsonType:'string'},rol:{enum:['ADMINISTRADOR','MARKETING','CONSULTA']},estado:{enum:['ACTIVO','INACTIVO']}}},
 campanas:{required:['_id','id_negocio','id_integrante','nombre','presupuesto','fecha_inicio','fecha_fin','estado'],properties:{_id:{bsonType:'int'},id_negocio:{bsonType:'int'},id_integrante:{bsonType:'int',minimum:1,maximum:5},nombre:{bsonType:'string'},presupuesto:{bsonType:['int','long','double','decimal'],minimum:0},fecha_inicio:{bsonType:'date'},fecha_fin:{bsonType:'date'},estado:{bsonType:'string'}}},
 publicaciones:{required:['_id','id_campana','plataforma','estado','fecha_programada'],properties:{_id:{bsonType:'int'},id_campana:{bsonType:'int'},plataforma:{enum:['FACEBOOK','INSTAGRAM','WHATSAPP']},estado:{bsonType:'string'},fecha_programada:{bsonType:'date'}}},
 resultados_diarios:{required:['_id','id_campana','fecha_resultado','impresiones','clics','ventas','monto_ventas','gasto_real'],properties:{_id:{bsonType:'int'},id_campana:{bsonType:'int'},fecha_resultado:{bsonType:'date'},impresiones:{bsonType:'int',minimum:0},clics:{bsonType:'int',minimum:0},ventas:{bsonType:'int',minimum:0},monto_ventas:{bsonType:['int','long','double','decimal'],minimum:0},gasto_real:{bsonType:['int','long','double','decimal'],minimum:0}}}
};
for(const [name,d] of Object.entries(defs)){
 if(!m.getCollectionNames().includes(name)){
  m.createCollection(name,{validator:{$jsonSchema:{bsonType:'object',required:d.required,properties:d.properties}},validationAction:'error'});
 } else print(`Aviso: ${name} ya existe; no cambio su validador ni sus datos.`);
}
m.negocios.createIndex({ruc:1},{unique:true});
m.usuarios.createIndex({id_negocio:1,rol:1});
m.campanas.createIndex({id_negocio:1,id_integrante:1});
m.publicaciones.createIndex({id_campana:1,fecha_programada:-1});
m.resultados_diarios.createIndex({id_campana:1,fecha_resultado:1},{unique:true});
print('OK estructura e indices; revisar db.getCollectionInfos() para validadores.');
})();
