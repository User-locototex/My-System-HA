-- Prueba de completitud y disyuncion; reconstruido == original y total_f0+total_f1 == original
SELECT 'negocio_pyme' tabla,
 (SELECT COUNT(*) FROM mype.negocio_pyme) original,
 (SELECT COUNT(*) FROM mype.frag_f0_negocio_pyme) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_negocio_pyme) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_negocio_pyme UNION ALL SELECT * FROM mype.frag_f1_negocio_pyme) union_total) reconstruido;
SELECT 'usuario' tabla,
 (SELECT COUNT(*) FROM mype.usuario) original,
 (SELECT COUNT(*) FROM mype.frag_f0_usuario) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_usuario) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_usuario UNION ALL SELECT * FROM mype.frag_f1_usuario) union_total) reconstruido;
SELECT 'campana_publicitaria' tabla,
 (SELECT COUNT(*) FROM mype.campana_publicitaria) original,
 (SELECT COUNT(*) FROM mype.frag_f0_campana_publicitaria) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_campana_publicitaria) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_campana_publicitaria UNION ALL SELECT * FROM mype.frag_f1_campana_publicitaria) union_total) reconstruido;
SELECT 'publico_objetivo' tabla,
 (SELECT COUNT(*) FROM mype.publico_objetivo) original,
 (SELECT COUNT(*) FROM mype.frag_f0_publico_objetivo) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_publico_objetivo) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_publico_objetivo UNION ALL SELECT * FROM mype.frag_f1_publico_objetivo) union_total) reconstruido;
SELECT 'copy_text_ia' tabla,
 (SELECT COUNT(*) FROM mype.copy_text_ia) original,
 (SELECT COUNT(*) FROM mype.frag_f0_copy_text_ia) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_copy_text_ia) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_copy_text_ia UNION ALL SELECT * FROM mype.frag_f1_copy_text_ia) union_total) reconstruido;
SELECT 'grafico_generado' tabla,
 (SELECT COUNT(*) FROM mype.grafico_generado) original,
 (SELECT COUNT(*) FROM mype.frag_f0_grafico_generado) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_grafico_generado) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_grafico_generado UNION ALL SELECT * FROM mype.frag_f1_grafico_generado) union_total) reconstruido;
SELECT 'publicacion' tabla,
 (SELECT COUNT(*) FROM mype.publicacion) original,
 (SELECT COUNT(*) FROM mype.frag_f0_publicacion) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_publicacion) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_publicacion UNION ALL SELECT * FROM mype.frag_f1_publicacion) union_total) reconstruido;
SELECT 'resultado_ventas' tabla,
 (SELECT COUNT(*) FROM mype.resultado_ventas) original,
 (SELECT COUNT(*) FROM mype.frag_f0_resultado_ventas) f0,
 (SELECT COUNT(*) FROM mype.frag_f1_resultado_ventas) f1,
 (SELECT COUNT(*) FROM (SELECT * FROM mype.frag_f0_resultado_ventas UNION ALL SELECT * FROM mype.frag_f1_resultado_ventas) union_total) reconstruido;
-- No sumar las dos copias de ROL porque el catalogo se replica deliberadamente.
SELECT (SELECT COUNT(*) FROM mype.rol) catalogo_original,(SELECT COUNT(*) FROM mype.frag_f0_rol) replica_f0,(SELECT COUNT(*) FROM mype.frag_f1_rol) replica_f1;
