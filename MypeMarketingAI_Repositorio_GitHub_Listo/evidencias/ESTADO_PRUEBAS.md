# Registro de pruebas y evidencias

**IMPORTANTE**: NO presentar las pruebas planeadas como ejecutadas. Cambiar una fila a APROBADA solo después de ejecutarla, incluir fecha, versión, comando, salida real y captura/log reproducible.

| Componente | Prueba | Estado al crear repositorio | Evidencia requerida |
|---|---|---|---|
| Scripts | Verificación estructural Python/Node | Ejecutada localmente (ver salida incluida al final del README) | Ejecutar `python tests/check_repo.py` |
| SQLite auxiliar | 9 tablas, indicadores, 5 reglas de integridad | EJECUTADA EN SIMULACIÓN (NO NATIVA) | `python tests/test_modelo_auxiliar_sqlite.py` |
| PostgreSQL | Instalación con 9 tablas | PENDIENTE NATIVA | Captura de 9 tablas y conteos |
| PostgreSQL | 5 pruebas negativas | PENDIENTE NATIVA | Salida `05_integrity_tests.sql` |
| PostgreSQL | pg_dump/pg_restore | PENDIENTE NATIVA | Salidas y comparación tras restauración |
| Oracle | Instalación 9 tablas y constraints | PENDIENTE NATIVA | Captura SQL*Plus/SQL Developer |
| Oracle | usuarios / Data Pump | PENDIENTE NATIVA | Salidas expdp/impdp |
| MongoDB | Colecciones, seed, consultas | PENDIENTE NATIVA | Salida mongosh/CI |
| MongoDB | Usuarios de BD | PENDIENTE NATIVA | Acceso permitido/denegado (sin claves) |
| MongoDB | Replica set 3 miembros | PENDIENTE NATIVA | rs.status y lectura en SECONDARY |
| MongoDB | mongodump/mongorestore | PENDIENTE NATIVA | Log de restore y conteos |
| Cassandra | 5 tablas, seed, consultas | PENDIENTE NATIVA | Capturas cqlsh |
| Cassandra | Roles reales autenticados | PENDIENTE NATIVA | Accesos permitidos/denegados |
| Cassandra | Exportación y restore | PENDIENTE NATIVA | CSV/log/resultado consulta |
| Fragmentación | Particiones F0/F1 | DISEÑO LÓGICO | Ejecutar vistas, comprobar reconstrucción |

En GitHub Actions, los resultados de los jobs automáticos serán evidencia válida **solo de esos jobs** si terminan correctamente. Nunca sustituyen las pruebas no configuradas en CI.
