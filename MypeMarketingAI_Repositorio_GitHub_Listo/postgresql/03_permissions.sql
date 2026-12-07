\set ON_ERROR_STOP on
GRANT USAGE ON SCHEMA mype TO mype_admin,mype_marketing,mype_consulta;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA mype TO mype_admin;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA mype TO mype_admin,mype_marketing;
GRANT SELECT ON mype.rol,mype.negocio_pyme TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON mype.campana_publicitaria,mype.publico_objetivo,mype.copy_text_ia,mype.grafico_generado,mype.publicacion,mype.resultado_ventas TO mype_marketing;
GRANT SELECT ON mype.v_resumen_campana TO mype_marketing,mype_consulta;
-- Propietario no concede datos fuera de la necesidad academica.
