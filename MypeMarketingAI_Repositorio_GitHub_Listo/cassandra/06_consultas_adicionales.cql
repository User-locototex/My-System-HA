USE mype_marketing_ai;
-- P5: Detalle de conversion (ventas y gasto) de una campana especifica.
SELECT fecha_resultado,ventas,monto_ventas,gasto_real FROM resultados_por_campana WHERE id_campana=2;
-- P6: Orden cronologico descendente de publicaciones de una campana (clustering ORDER BY).
SELECT id_publicacion,plataforma,fecha_programada FROM publicaciones_por_campana WHERE id_campana=3 LIMIT 10;
-- P7: Consulta directa de perfil de negocio, sin ALLOW FILTERING.
SELECT nombre_comercial,rubro FROM negocios_por_id WHERE id_negocio=5;
-- P8: Usuarios de la empresa sin escaneo global.
SELECT nombre,rol,estado FROM usuarios_por_negocio WHERE id_negocio=1;
