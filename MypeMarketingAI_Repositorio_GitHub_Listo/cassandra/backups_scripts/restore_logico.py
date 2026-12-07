"""Importa un backup CSV a keyspace de ensayo MYPE_MARKETING_RESTORE.
No borra ni altera la base original. No ejecuta si destino no esta vacio.
Requiere cqlsh en PATH, credenciales de sesion gestionadas de forma externa.
"""
from pathlib import Path
import subprocess,sys
if len(sys.argv)!=2: raise SystemExit('Uso: python restore_logico.py RUTA_BACKUP')
folder=Path(sys.argv[1]).resolve()
base=Path(__file__).resolve().parents[2]
schema=(base/'cassandra'/'01_schema.cql').read_text(encoding='utf-8')
schema=schema.replace('mype_marketing_ai','mype_marketing_restore')
tables=['negocios_por_id','usuarios_por_negocio','campanas_por_negocio','publicaciones_por_campana','resultados_por_campana']
missing=[t for t in tables if not (folder/(t+'.csv')).is_file()]
if missing:raise SystemExit('Faltan CSV '+repr(missing))
# Requiere una instancia dedicada con keyspace de restore aun inexistente.
pre=subprocess.run(['cqlsh','-e',"SELECT keyspace_name FROM system_schema.keyspaces WHERE keyspace_name = 'mype_marketing_restore';"],capture_output=True,text=True)
if pre.returncode!=0: raise SystemExit('No se pudo verificar el destino: '+pre.stderr)
if 'mype_marketing_restore' in pre.stdout:raise SystemExit('Ya existe keyspace mype_marketing_restore. Usar entorno nuevo y no borrar datos.')
script=folder/'restore_generado.cql'
commands=schema+'\nUSE mype_marketing_restore;\n'
for table in tables:
 commands+=f"COPY {table} FROM '{(folder/(table+'.csv')).as_posix()}' WITH HEADER=true;\n"
commands+='DESCRIBE KEYSPACE mype_marketing_restore;\n'
script.write_text(commands,encoding='utf-8')
r=subprocess.run(['cqlsh','-f',str(script)],capture_output=True,text=True)
(folder/'restore_log.txt').write_text(r.stdout+'\n'+r.stderr,encoding='utf-8')
print(r.stdout); print(r.stderr,file=sys.stderr)
if r.returncode:raise SystemExit(r.returncode)
print('Importacion ejecutada. Verificar errores en log y los 5 conteos antes de afirmar exito.')
