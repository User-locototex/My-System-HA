(function () {
// Datos 100% ficticios: 100 campañas por cada uno de 5 integrantes.
// Ejecute después de 01_modelo.js. Se detiene si ya hay datos en las colecciones.
const mdb = db.getSiblingDB('mype_marketing_ai');
const nombres = ['negocios','usuarios','campanas','publicaciones','resultados_diarios'];
for (const n of nombres) {
  if (!mdb.getCollectionNames().includes(n)) throw new Error('Falta colección: '+n);
  if (mdb.getCollection(n).countDocuments({})!==0) throw new Error('Colección NO VACÍA: '+n+'. No se borra información.');
}
const negocios = Array.from({length:10},(_,j)=>({
  _id:j+1, nombre_comercial:`MYPE Demo ${j+1}`, razon_social:`MYPE DEMO ${j+1} SAC`,
  ruc:String(20000000000+j+1), rubro:(j%2===0?'Restaurante':'Boutique'),
  correo:`negocio${j+1}@example.com`, estado:'ACTIVO'
}));
const usuarios = Array.from({length:30},(_,j)=>({
  _id:j+1, id_negocio:Math.floor(j/3)+1, nombre:`Usuario Demo ${j+1}`,
  rol:['ADMINISTRADOR','MARKETING','CONSULTA'][j%3], estado:'INACTIVO'
}));
const campanas=[],publicaciones=[],resultados=[];
for(let i=1;i<=500;i++){
  const id_negocio=(i===3?1:((i-1)%10)+1);
  const integrante=Math.floor((i-1)/100)+1;
  const d=(i%27)+1;
  const day=String(d).padStart(2,'0');
  const f=new Date(`2026-09-${day}T12:00:00-05:00`);
  const impresiones=500+(i%10)*100;
  const clics=25+(i%18)*4;
  const ventas=1+(i%7);
  const monto_ventas=ventas*30;
  const gasto_real=10+(i%8)*5;
  campanas.push({_id:i,id_negocio,id_integrante:integrante,
    nombre:i===1?'Promo hamburguesas':i===2?'Nueva coleccion':i===3?'Menu de octubre':`Campaña demo ${i}`,
    objetivo:'Incrementar consultas registradas', presupuesto:100+(i%9)*50,
    fecha_inicio:new Date('2026-09-01T00:00:00-05:00'),
    fecha_fin:new Date('2026-10-31T23:59:59-05:00'), estado:'FINALIZADA'});
  publicaciones.push({_id:i,id_campana:i,plataforma:['INSTAGRAM','FACEBOOK','WHATSAPP'][i%3],
    texto:`Contenido ficticio de campaña ${i}. Consulta disponibilidad.`,
    estado:'PUBLICADA',fecha_programada:f,fecha_publicacion:f,
    url_imagen:'assets/pieza-demo.svg'});
  resultados.push({_id:i,id_campana:i,fecha_resultado:f, impresiones,alcance:Math.floor(impresiones*0.8),
    clics,mensajes:Math.floor(clics*0.3),leads:Math.floor(clics*0.15),ventas,
    monto_ventas,gasto_real});
}
mdb.negocios.insertMany(negocios,{ordered:true});
mdb.usuarios.insertMany(usuarios,{ordered:true});
mdb.campanas.insertMany(campanas,{ordered:true});
mdb.publicaciones.insertMany(publicaciones,{ordered:true});
mdb.resultados_diarios.insertMany(resultados,{ordered:true});
printjson({negocios:mdb.negocios.countDocuments({}),usuarios:mdb.usuarios.countDocuments({}),
  campanas:mdb.campanas.countDocuments({}),publicaciones:mdb.publicaciones.countDocuments({}),
  resultados_diarios:mdb.resultados_diarios.countDocuments({})});
printjson(mdb.campanas.aggregate([{$group:{_id:'$id_integrante',total:{$sum:1}}},{$sort:{_id:1}}]).toArray());

})();
