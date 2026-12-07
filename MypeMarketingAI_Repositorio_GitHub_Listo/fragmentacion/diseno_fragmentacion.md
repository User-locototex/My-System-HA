# Diseño horizontal completo para las 9 entidades SQL

## Objetivo y criterio

Cada negocio (`id_negocio`) y todos sus datos operativos van al mismo fragmento, para mantener la localidad de consultas. Dos nodos lógicos: **F0** para negocios con `id_negocio % 2 = 0` y **F1** para `id_negocio % 2 = 1`. Se trata de un **diseño**, no replicación real entre servidores.

| Entidad original | Regla de fragmentación | Reconstrucción |
|---|---|---|
| `rol` | Replicar catálogo completo en F0 y F1 | Una copia lógica, no `UNION ALL` de duplicados |
| `negocio_pyme` | horizontal primaria por `id_negocio % 2` | `UNION ALL` F0 + F1 |
| `usuario` | horizontal derivada por `usuario.id_negocio` | `UNION ALL` F0 + F1 |
| `campana_publicitaria` | horizontal primaria por `id_negocio % 2` | `UNION ALL` F0 + F1 |
| `publico_objetivo` | horizontal derivada por `campana_publicitaria.id_negocio` | `UNION ALL` F0 + F1 |
| `copy_text_ia` | horizontal derivada por `campana_publicitaria.id_negocio` | `UNION ALL` F0 + F1 |
| `grafico_generado` | horizontal derivada por `campana_publicitaria.id_negocio` | `UNION ALL` F0 + F1 |
| `publicacion` | horizontal derivada por `campana_publicitaria.id_negocio` | `UNION ALL` F0 + F1 |
| `resultado_ventas` | horizontal derivada por `campana_publicitaria.id_negocio` | `UNION ALL` F0 + F1 |

## Propiedades a demostrar

1. **Completitud:** cada fila pertenece a un fragmento (par o impar).
2. **Disyunción:** F0 y F1 no comparten registros, salvo la replicación deliberada de `rol`.
3. **Reconstrucción:** `F0 UNION ALL F1` recupera los datos originales sin duplicados (exceptuando `rol`).
4. **Localidad:** las filas hijas van al mismo fragmento que su campaña o negocio.
5. **Integridad:** FK y reglas deben verificarse globalmente si se almacenan fragmentos en servidores separados; esto no queda garantizado solo por vistas SQL.
6. **Fallo de un nodo:** el otro fragmento no contiene por sí solo el total de datos. Planificar copias/recuperación por nodo.

## Demostración inicial

Ejecutar el archivo `fragmentacion/01_fragmentos_logicos_postgresql.sql` conectado a `mype_marketing_ai`. No modifica objetos: solo hace SELECT con CTE. Conservar capturas de los totales y comparación de conteos.

## Si el profesor pide particionado físico

No ejecutar un `ALTER TABLE ... PARTITION BY` directo sobre el esquema existente. PostgreSQL requiere nuevas tablas particionadas/migración y que las restricciones PK/UNIQUE incluyan la columna de particionado. El diseño actual usa claves `id_campana` sin `id_negocio` en ciertas tablas; migrar requiere rediseñar claves y FK. Este archivo no afirma un particionado físico ni Oracle sharding.
