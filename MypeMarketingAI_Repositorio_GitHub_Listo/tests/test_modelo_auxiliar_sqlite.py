"""Prueba AUXILIAR de reglas de datos y consultas sobre SQLite en memoria.

NO es ejecución de PostgreSQL, Oracle, MongoDB ni Cassandra. Adapta la sintaxis
mínima del esquema PostgreSQL para examinar coherencia de la semilla.
"""
from pathlib import Path
import re
import sqlite3

ROOT=Path(__file__).resolve().parents[1]
model=(ROOT/'postgresql'/'01_schema.sql').read_text(encoding='utf-8')
seed=(ROOT/'postgresql'/'02_seed_500.sql').read_text(encoding='utf-8')
source=model+'\n'+seed
source=re.sub(r'(?m)^\\.*(?:\n|$)','',source)
source=re.sub(r'(?m)^SET search_path.*(?:\n|$)','',source)
source=re.sub(r'(?i)\binteger GENERATED ALWAYS AS IDENTITY PRIMARY KEY\b','INTEGER PRIMARY KEY AUTOINCREMENT',source)
source=re.sub(r"(?i)\b(?:DATE|TIMESTAMP) '([^']+)'",r"'\1'",source)
conn=sqlite3.connect(':memory:')
conn.execute('PRAGMA foreign_keys=ON')
conn.executescript(source)
counts={'rol':3,'negocio_pyme':10,'usuario':30,'campana_publicitaria':500,'publico_objetivo':500,
        'copy_text_ia':500,'grafico_generado':500,'publicacion':500,'resultado_ventas':500}
for table,expected in counts.items():
    actual=conn.execute(f'SELECT COUNT(*) FROM {table}').fetchone()[0]
    assert actual==expected,(table,actual,expected)
groups=conn.execute('SELECT id_integrante, COUNT(*) FROM campana_publicitaria GROUP BY id_integrante').fetchall()
assert groups==[(i,100) for i in range(1,6)],groups
rows=conn.execute('SELECT COUNT(*) FROM v_resumen_campana').fetchone()[0]
assert rows==500,rows
for camp_id,ctr,roas in conn.execute('SELECT id_campana, ctr_porcentaje, roas FROM v_resumen_campana'):
    assert ctr is not None and ctr>=0,(camp_id,'ctr',ctr)
    assert roas is not None and roas>=0,(camp_id,'roas',roas)

invalid=[
 ('FK inexistente',"INSERT INTO publico_objetivo(id_campana,edad_minima,edad_maxima,ubicacion,intereses) VALUES (99999,18,30,'Lima','Demo')"),
 ('Fechas invertidas',"INSERT INTO campana_publicitaria(id_negocio,id_integrante,nombre,objetivo,fecha_inicio,fecha_fin) VALUES (1,1,'Invalida','Prueba','2026-10-31','2026-10-01')"),
 ('Copy de otra campaña',"INSERT INTO publicacion(id_campana,id_copy,plataforma,fecha_programada) VALUES (1,2,'FACEBOOK',CURRENT_TIMESTAMP)"),
 ('Métrica negativa',"UPDATE resultado_ventas SET clics=-1 WHERE id_resultado=1"),
 ('Día duplicado',"INSERT INTO resultado_ventas(id_campana,fecha_resultado) VALUES (1,'2026-09-02')"),
]
for label,statement in invalid:
    try:
        conn.execute('SAVEPOINT negative')
        conn.execute(statement)
    except sqlite3.IntegrityError:
        print('PASS AUXILIAR: rechazo',label)
    else:
        raise AssertionError('Operación inválida aceptada: '+label)
    finally:
        conn.execute('ROLLBACK TO negative')
        conn.execute('RELEASE negative')
print('PASS AUXILIAR: 9 tablas, 500 campañas, 5 grupos de 100, vista y 5 reglas de integridad.')
print('AVISO: ejecución auxiliar SQLite; no constituye prueba nativa de PostgreSQL/Oracle.')
