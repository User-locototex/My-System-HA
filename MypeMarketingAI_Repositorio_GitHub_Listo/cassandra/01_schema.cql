-- Laboratorio con UN SOLO nodo. Para cluster multiservidor adaptar NetworkTopologyStrategy y RF.
CREATE KEYSPACE IF NOT EXISTS mype_marketing_ai WITH replication = {'class':'SimpleStrategy','replication_factor':1} AND durable_writes = true;
USE mype_marketing_ai;
CREATE TABLE IF NOT EXISTS negocios_por_id (
 id_negocio int PRIMARY KEY, nombre_comercial text, rubro text, ruc text
);
CREATE TABLE IF NOT EXISTS usuarios_por_negocio (
 id_negocio int, id_usuario int, nombre text, rol text, estado text,
 PRIMARY KEY ((id_negocio),id_usuario)
);
CREATE TABLE IF NOT EXISTS campanas_por_negocio (
 id_negocio int, id_campana int, id_integrante int, nombre text,
 presupuesto decimal, fecha_inicio date, fecha_fin date, estado text,
 PRIMARY KEY ((id_negocio),id_campana)
);
CREATE TABLE IF NOT EXISTS publicaciones_por_campana (
 id_campana int, fecha_programada timestamp, id_publicacion int,
 plataforma text, texto text, estado text,
 PRIMARY KEY ((id_campana),fecha_programada,id_publicacion)
) WITH CLUSTERING ORDER BY (fecha_programada DESC,id_publicacion ASC);
CREATE TABLE IF NOT EXISTS resultados_por_campana (
 id_campana int, fecha_resultado date, impresiones int, alcance int,
 clics int, mensajes int, leads int, ventas int, monto_ventas decimal, gasto_real decimal,
 PRIMARY KEY ((id_campana),fecha_resultado)
) WITH CLUSTERING ORDER BY (fecha_resultado DESC);
