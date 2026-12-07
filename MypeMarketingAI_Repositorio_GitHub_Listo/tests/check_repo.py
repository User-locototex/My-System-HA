#!/usr/bin/env python3
"""Pruebas de estructura y semillas. NO sustituye ejecutar motores reales."""
from pathlib import Path
import re, subprocess, sys, ast
ROOT=Path(__file__).resolve().parents[1]
expected_sql={
 'rol':3,'negocio_pyme':10,'usuario':30,'campana_publicitaria':500,
 'publico_objetivo':500,'copy_text_ia':500,'grafico_generado':500,
 'publicacion':500,'resultado_ventas':500,
}
for engine in ('postgresql','oracle'):
    schema=(ROOT/engine/'01_schema.sql').read_text(encoding='utf-8')
    seed=(ROOT/engine/'02_seed_500.sql').read_text(encoding='utf-8')
    tables=re.findall(r'CREATE\s+TABLE\s+(\w+)',schema,re.I)
    assert len(tables)==9 and set(tables)==set(expected_sql),(engine,'tablas',tables)
    assert schema.upper().count('PRIMARY KEY')==9,(engine,'primary keys')
    for table,n in expected_sql.items():
        actual=len(re.findall(r'INSERT\s+INTO\s+'+table+r'\s*\(',seed,re.I))
        assert actual==n,(engine,table,actual,n)
    groups=[]
    for line in seed.splitlines():
        if re.match(r'INSERT INTO campana_publicitaria\(',line,re.I):
            m=re.search(r'VALUES \(\d+,([1-5]),',line)
            assert m, (engine,'grupo no determinado')
            groups.append(int(m.group(1)))
    assert groups.count(1)==100 and all(groups.count(i)==100 for i in range(1,6)),(engine,groups)
    assert 'CREATE VIEW v_resumen_campana' in schema
    assert (ROOT/engine/'04_verify.sql').is_file()
    print('PASS: modelo, 500 campañas, 100/grupo y semillas',engine)
cs=(ROOT/'cassandra'/'01_schema.cql').read_text(encoding='utf-8')
seed=(ROOT/'cassandra'/'02_seed_500.cql').read_text(encoding='utf-8')
ctables=re.findall(r'CREATE TABLE IF NOT EXISTS\s+(\w+)',cs,re.I)
assert len(ctables)==5 and len(set(ctables))==5,ctables
for t,n in {'negocios_por_id':10,'usuarios_por_negocio':30,'campanas_por_negocio':500,'publicaciones_por_campana':500,'resultados_por_campana':500}.items():
    found=len(re.findall(r'INSERT\s+INTO\s+'+t+r'\s*\(',seed,re.I))
    assert found==n,(t,found,n)
print('PASS: 5 tablas Cassandra y 500 campañas/publicaciones/resultados de ejemplo')
for fp in sorted((ROOT/'mongodb').rglob('*.js')):
    subprocess.run(['node','--check',str(fp)],check=True,capture_output=True,text=True)
print('PASS: sintaxis JavaScript MongoDB/replicación')
for fp in sorted((ROOT/'cassandra').rglob('*.py')):
    ast.parse(fp.read_text(encoding='utf-8'),filename=str(fp))
print('PASS: sintaxis Python de utilidades Cassandra')
for fp in ROOT.rglob('*.sql'):
    assert '\x00' not in fp.read_text(encoding='utf-8')
print('PASS: verificación estática completada; no se ha probado ningún motor real en este comando')
