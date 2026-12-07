-- Requiere Cassandra con PasswordAuthenticator y CassandraAuthorizer activados y sesión superusuario.
-- Define roles de grupo NOLOGIN, sin contraseñas incrustadas.
CREATE ROLE IF NOT EXISTS mype_admin WITH LOGIN = false;
CREATE ROLE IF NOT EXISTS mype_marketing WITH LOGIN = false;
CREATE ROLE IF NOT EXISTS mype_consulta WITH LOGIN = false;
GRANT ALL PERMISSIONS ON KEYSPACE mype_marketing_ai TO mype_admin;
GRANT SELECT ON TABLE mype_marketing_ai.campanas_por_negocio TO mype_marketing;
GRANT MODIFY ON TABLE mype_marketing_ai.campanas_por_negocio TO mype_marketing;
GRANT SELECT ON TABLE mype_marketing_ai.publicaciones_por_campana TO mype_marketing;
GRANT MODIFY ON TABLE mype_marketing_ai.publicaciones_por_campana TO mype_marketing;
GRANT SELECT ON TABLE mype_marketing_ai.resultados_por_campana TO mype_marketing;
GRANT MODIFY ON TABLE mype_marketing_ai.resultados_por_campana TO mype_marketing;
GRANT SELECT ON TABLE mype_marketing_ai.negocios_por_id TO mype_consulta;
GRANT SELECT ON TABLE mype_marketing_ai.campanas_por_negocio TO mype_consulta;
GRANT SELECT ON TABLE mype_marketing_ai.publicaciones_por_campana TO mype_consulta;
GRANT SELECT ON TABLE mype_marketing_ai.resultados_por_campana TO mype_consulta;
-- Crear usuarios LOGIN con password FUERA del repositorio en sesión administrativa interactiva:
-- CREATE ROLE admin_mype WITH PASSWORD = '<clave_segura>' AND LOGIN = true;
-- GRANT mype_admin TO admin_mype;
-- CREATE ROLE marketing_mype WITH PASSWORD = '<clave_segura>' AND LOGIN = true;
-- GRANT mype_marketing TO marketing_mype;
-- CREATE ROLE consulta_mype WITH PASSWORD = '<clave_segura>' AND LOGIN = true;
-- GRANT mype_consulta TO consulta_mype;
-- IMPORTANTE: en Cassandra MODIFY autoriza también DELETE; no hay control INSERT/UPDATE-only como en Mongo.
