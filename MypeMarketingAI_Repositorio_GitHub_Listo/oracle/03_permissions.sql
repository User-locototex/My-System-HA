WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET DEFINE OFF
-- Ejecutar MYPE_OWNER
GRANT SELECT,INSERT,UPDATE,DELETE ON rol TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON negocio_pyme TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON usuario TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON campana_publicitaria TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON publico_objetivo TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON copy_text_ia TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON grafico_generado TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON publicacion TO mype_admin;
GRANT SELECT,INSERT,UPDATE,DELETE ON resultado_ventas TO mype_admin;
GRANT SELECT ON rol TO mype_marketing;
GRANT SELECT ON negocio_pyme TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON campana_publicitaria TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON publico_objetivo TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON copy_text_ia TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON grafico_generado TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON publicacion TO mype_marketing;
GRANT SELECT,INSERT,UPDATE ON resultado_ventas TO mype_marketing;
GRANT SELECT ON v_resumen_campana TO mype_admin,mype_marketing,mype_consulta;
