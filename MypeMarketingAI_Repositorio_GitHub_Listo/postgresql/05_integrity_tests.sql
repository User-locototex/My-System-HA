\set ON_ERROR_STOP on
SET search_path TO mype,public;
DO $$ BEGIN
 INSERT INTO publico_objetivo(id_campana,edad_minima,edad_maxima,ubicacion,intereses) VALUES (99999,18,30,'Lima','Demo');
 RAISE EXCEPTION 'FALLO FK';
EXCEPTION WHEN foreign_key_violation THEN RAISE NOTICE 'OK: FK rechazada'; END $$;
DO $$ BEGIN
 INSERT INTO campana_publicitaria(id_negocio,nombre,objetivo,fecha_inicio,fecha_fin) VALUES (1,'Invalida','Prueba',DATE '2026-10-31',DATE '2026-10-01');
 RAISE EXCEPTION 'FALLO fechas';
EXCEPTION WHEN check_violation THEN RAISE NOTICE 'OK: fechas'; END $$;
DO $$ BEGIN
 INSERT INTO publicacion(id_campana,id_copy,plataforma,fecha_programada) VALUES (1,2,'FACEBOOK',CURRENT_TIMESTAMP);
 RAISE EXCEPTION 'FALLO campana ajena';
EXCEPTION WHEN foreign_key_violation THEN RAISE NOTICE 'OK: recurso de otra campana'; END $$;
DO $$ BEGIN
 UPDATE resultado_ventas SET clics=-1 WHERE id_resultado=1;
 RAISE EXCEPTION 'FALLO metrica negativa';
EXCEPTION WHEN check_violation THEN RAISE NOTICE 'OK: metrica negativa'; END $$;
DO $$ BEGIN
 INSERT INTO resultado_ventas(id_campana,fecha_resultado) VALUES(1,DATE '2026-09-02');
 RAISE EXCEPTION 'FALLO fecha duplicada';
EXCEPTION WHEN unique_violation THEN RAISE NOTICE 'OK: fecha duplicada'; END $$;
