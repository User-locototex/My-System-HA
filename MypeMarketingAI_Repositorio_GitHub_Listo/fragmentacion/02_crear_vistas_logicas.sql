-- DEMOSTRACION DE FRAGMENTACION LOGICA NO FISICA. Crear vistas solo en laboratorio.
-- Ejecutar conectado a mype_marketing_ai como propietario tecnico.
BEGIN;
CREATE OR REPLACE VIEW mype.frag_f0_negocio_pyme AS SELECT t.* FROM mype.negocio_pyme t WHERE MOD(t.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_negocio_pyme AS SELECT t.* FROM mype.negocio_pyme t WHERE MOD(t.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_usuario AS SELECT t.* FROM mype.usuario t WHERE MOD(t.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_usuario AS SELECT t.* FROM mype.usuario t WHERE MOD(t.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_campana_publicitaria AS SELECT t.* FROM mype.campana_publicitaria t WHERE MOD(t.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_campana_publicitaria AS SELECT t.* FROM mype.campana_publicitaria t WHERE MOD(t.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_publico_objetivo AS SELECT t.* FROM mype.publico_objetivo t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_publico_objetivo AS SELECT t.* FROM mype.publico_objetivo t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_copy_text_ia AS SELECT t.* FROM mype.copy_text_ia t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_copy_text_ia AS SELECT t.* FROM mype.copy_text_ia t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_grafico_generado AS SELECT t.* FROM mype.grafico_generado t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_grafico_generado AS SELECT t.* FROM mype.grafico_generado t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_publicacion AS SELECT t.* FROM mype.publicacion t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_publicacion AS SELECT t.* FROM mype.publicacion t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_resultado_ventas AS SELECT t.* FROM mype.resultado_ventas t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=0;
CREATE OR REPLACE VIEW mype.frag_f1_resultado_ventas AS SELECT t.* FROM mype.resultado_ventas t JOIN mype.campana_publicitaria c ON c.id_campana=t.id_campana WHERE MOD(c.id_negocio,2)=1;
CREATE OR REPLACE VIEW mype.frag_f0_rol AS SELECT * FROM mype.rol;
CREATE OR REPLACE VIEW mype.frag_f1_rol AS SELECT * FROM mype.rol;
COMMIT;
