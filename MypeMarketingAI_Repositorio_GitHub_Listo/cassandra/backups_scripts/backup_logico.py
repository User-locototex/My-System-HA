"""Exportacion academica a CSV mediante cqlsh COPY TO, no sustituye snapshot fisico.
Requiere cqlsh en PATH; credenciales se gestionan en cqlshrc, no en codigo.
"""
from pathlib import Path
from datetime import datetime
import subprocess, sys
base=Path(__file__).resolve().parents[2]
out=base/'backups'/'cassandra'/datetime.now().strftime('%Y%m%d_%H%M%S')
out.mkdir(parents=True,exist_ok=True)
tables=['negocios_por_id','usuarios_por_negocio','campanas_por_negocio','publicaciones_por_campana','resultados_por_campana']
commands='USE mype_marketing_ai;\n'+''.join(f"COPY {table} TO '{(out/(table+'.csv')).as_posix()}' WITH HEADER=true;\n" for table in tables)
commands+='DESCRIBE KEYSPACE mype_marketing_ai;\n'
script=out/'backup.cql'
script.write_text(commands,encoding='utf-8')
r=subprocess.run(['cqlsh','-f',str(script)],capture_output=True,text=True)
(out/'log.txt').write_text(r.stdout+'\n'+r.stderr,encoding='utf-8')
print(r.stdout);print(r.stderr,file=sys.stderr)
if r.returncode: raise SystemExit(r.returncode)
missing=[t for t in tables if not (out/(t+'.csv')).exists()]
if missing: raise SystemExit('Faltan CSV: '+str(missing))
print('Se exportaron CSV a',out,'; verificar contenido y restaurar en keyspace aislado')
