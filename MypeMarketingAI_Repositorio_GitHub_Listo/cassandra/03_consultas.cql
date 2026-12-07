USE mype_marketing_ai;
-- P1 ¿Qué campañas está gestionando la MYPE con ID 1?
SELECT id_campana,nombre,presupuesto,estado FROM campanas_por_negocio WHERE id_negocio=1;
-- P2 ¿Qué contenido se publicó para la campaña 1 y cuándo?
SELECT id_publicacion,plataforma,fecha_programada,estado FROM publicaciones_por_campana WHERE id_campana=1;
-- P3 ¿Cuáles son las métricas diarias de la campaña 1 durante septiembre 2026?
SELECT fecha_resultado,impresiones,clics,ventas,monto_ventas,gasto_real FROM resultados_por_campana
 WHERE id_campana=1 AND fecha_resultado >= '2026-09-01' AND fecha_resultado <= '2026-09-30';
-- P4 ¿Cuántas campañas tiene la MYPE 1? Una agregación limitada a UNA partición.
SELECT COUNT(*) FROM campanas_por_negocio WHERE id_negocio=1;
-- Cassandra no ejecuta JOIN SQL ni GROUP BY libre. Para agregados interempresas se diseña otra tabla o se calcula fuera del motor.
