\set ON_ERROR_STOP on
SET search_path TO mype,public;
-- Registros esperados en un motor nuevo: 3,10,30 y 500 en cada tabla operativa.
SELECT 'rol' tabla,COUNT(*) cantidad FROM rol
UNION ALL SELECT 'negocio_pyme',COUNT(*) FROM negocio_pyme
UNION ALL SELECT 'usuario',COUNT(*) FROM usuario
UNION ALL SELECT 'campana_publicitaria',COUNT(*) FROM campana_publicitaria
UNION ALL SELECT 'publico_objetivo',COUNT(*) FROM publico_objetivo
UNION ALL SELECT 'copy_text_ia',COUNT(*) FROM copy_text_ia
UNION ALL SELECT 'grafico_generado',COUNT(*) FROM grafico_generado
UNION ALL SELECT 'publicacion',COUNT(*) FROM publicacion
UNION ALL SELECT 'resultado_ventas',COUNT(*) FROM resultado_ventas;
SELECT id_campana,impresiones,clics,ventas,ingresos,gasto_real,ctr_porcentaje,roas
 FROM v_resumen_campana WHERE id_campana IN(1,2,3) ORDER BY id_campana;

-- Cada integrante debe tener exactamente 100 campanas ficticias.
SELECT id_integrante, COUNT(*) AS total_campanas FROM campana_publicitaria GROUP BY id_integrante ORDER BY id_integrante;
