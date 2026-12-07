// Ejecutar con cuenta autorizada y --auth habilitado; pregunta contraseñas sin eco.
(function(){
const m=db.getSiblingDB('mype_marketing_ai');
const mk=(name,cols,actions)=>({role:name,privileges:cols.map(c=>({resource:{db:'mype_marketing_ai',collection:c},actions})),roles:[]});
const d={
  mype_consulta:mk('mype_consulta',['campanas','publicaciones','resultados_diarios'],['find']),
  mype_marketing:mk('mype_marketing',['campanas','publicaciones','resultados_diarios'],['find','insert','update'])
};
for(const [name,role] of Object.entries(d)){ if(!m.getRole(name)) m.createRole(role); }
for(const [user,role] of [['consulta_mype','mype_consulta'],['marketing_mype','mype_marketing']]){
 if(!m.getUser(user)) m.createUser({user,pwd:passwordPrompt(),roles:[{role,db:'mype_marketing_ai'}]});
}
// Perfil administrador: readWrite en base del laboratorio, NO clusterAdmin ni superuser.
if(!m.getUser('admin_mype')) m.createUser({user:'admin_mype',pwd:passwordPrompt(),roles:[{role:'readWrite',db:'mype_marketing_ai'}]});
print('Cuentas con privilegios diferenciados; probar acceso y denegacion usando --authenticationDatabase mype_marketing_ai');
})();
