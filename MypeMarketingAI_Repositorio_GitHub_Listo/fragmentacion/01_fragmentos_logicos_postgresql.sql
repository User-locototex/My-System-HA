-- Consulta demostrativa de fragmentación horizontal lógica, sin crear objetos.
-- Se ejecuta en PostgreSQL sobre la base anterior; no son fragmentos físicos.
WITH todas AS (SELECT id_negocio FROM mype.negocio_pyme),
 f0 AS (SELECT id_negocio FROM todas WHERE MOD(id_negocio,2)=0),
 f1 AS (SELECT id_negocio FROM todas WHERE MOD(id_negocio,2)=1)
SELECT (SELECT COUNT(*) FROM todas) AS original,
       (SELECT COUNT(*) FROM f0) AS fragmento_0,
       (SELECT COUNT(*) FROM f1) AS fragmento_1,
       (SELECT COUNT(*) FROM f0)+(SELECT COUNT(*) FROM f1) AS reconstruido;

WITH origen AS (SELECT id_campana,id_negocio FROM mype.campana_publicitaria),
 f0 AS (SELECT * FROM origen WHERE MOD(id_negocio,2)=0),
 f1 AS (SELECT * FROM origen WHERE MOD(id_negocio,2)=1)
SELECT (SELECT COUNT(*) FROM origen) AS original,
       (SELECT COUNT(*) FROM f0) AS fragmento_0,
       (SELECT COUNT(*) FROM f1) AS fragmento_1,
       (SELECT COUNT(*) FROM (SELECT * FROM f0 UNION ALL SELECT * FROM f1) como_reconstruccion) AS reconstruido;

-- Fragmentación DERIVADA: resultados siguen el negocio de su campaña.
SELECT CASE WHEN MOD(c.id_negocio,2)=0 THEN 'F0' ELSE 'F1' END AS fragmento,
       COUNT(*) AS registros_resultados
FROM mype.resultado_ventas r
JOIN mype.campana_publicitaria c ON c.id_campana=r.id_campana
GROUP BY CASE WHEN MOD(c.id_negocio,2)=0 THEN 'F0' ELSE 'F1' END
ORDER BY fragmento;
