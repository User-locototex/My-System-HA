# MypeMarketing AI — Base de Datos II · Segundo entregable

> **Estado real:** repositorio de laboratorio con código preparado y revisado estáticamente. La ejecución nativa en PostgreSQL, MongoDB, Oracle y Cassandra **no está certificada** hasta que se ejecuten las pruebas y se conserven los logs reales. La integración continua permite verificar PostgreSQL y MongoDB en GitHub Actions al subir el repositorio.

## Alcance

- **PostgreSQL:** 9 tablas relacionales, 500 campañas de ejemplo, 5 grupos de 100, 5 pruebas negativas de integridad, permisos, respaldo y restore.
- **Oracle:** modelo relacional equivalente, Data Pump, usuarios y pruebas (la ejecución requiere Oracle 21c XE o instancia compatible).
- **MongoDB:** 5 colecciones con validadores/índices, carga ficticia, consultas agregadas, permisos, backup/restore y una demostración de replica set local de tres nodos.
- **Cassandra:** 5 tablas orientadas a consultas, datos ficticios, roles y exportación/importación CSV de laboratorio, más indicaciones de snapshot físico.
- **Fragmentación:** vistas horizontales **lógicas**, no fragmentación física entre servidores.

Son cuatro **implementaciones independientes**, no una sincronización o cluster distribuido entre motores. No hay interfaz web ni generación real mediante IA.

## Inicio rápido

1. Lee [INICIAR_AQUI.md](INICIAR_AQUI.md), que contiene los comandos para Windows.
2. Para validar los archivos, ejecuta `python tests/check_repo.py` y `node --check mongodb/01_modelo.js` (y demás archivos JS). En GitHub, el workflow lo hace automáticamente.
3. Opcionalmente ejecuta `python tests/test_modelo_auxiliar_sqlite.py` para el ensayo auxiliar sin servidores. Para ejecutar las BD en tu PC/VM, usa los comandos de la guía y **no reejecutes las semillas** sobre bases existentes.
4. Para documentar resultados reales, completa [evidencias/ESTADO_PRUEBAS.md](evidencias/ESTADO_PRUEBAS.md) y adjunta logs/capturas. No publiques contraseñas.

## Pruebas automáticas

El workflow [.github/workflows/validacion.yml](.github/workflows/validacion.yml) se ejecuta en cada push o pull request:
- Validación estática: estructura, 500 registros semilla por tabla principal, 100 campañas por grupo en SQL y sintaxis JavaScript/Python.
- Prueba auxiliar SQLite en memoria: valida restricciones e indicadores del esquema relacional adaptado; **no es PostgreSQL ni Oracle**.
- PostgreSQL nativo con datos, consultas de conteo, integridad, backup y restore.
- MongoDB nativo con colecciones, semilla, agregaciones, validación, backup y restore.

Oracle, Cassandra, permisos completos y replica set local **requieren pruebas adicionales** en máquinas preparadas. Los indicadores de CI solo demuestran los jobs que finalizaron correctamente; no validan automáticamente otros motores.

## Estructura

```
postgresql/          Creación, carga, permisos, consultas y backup/restore
oracle/              Modelo equivalente y Oracle Data Pump
mongodb/             Colecciones, consultas, usuarios, replica set y backups
cassandra/           Tablas CQL, consultas, roles y respaldos
fragmentacion/       Fragmentación horizontal lógica documentada
 diagramas/          Diagramas y fuentes editables
tests/              Pruebas estáticas y ensayo SQLite del repositorio
 evidencias/         Matriz de ensayos pendientes/completados
 .github/workflows/  CI estática + pruebas PostgreSQL y MongoDB
```

## Seguridad y publicación

- Publica únicamente **datos ficticios**. Nunca incluyas `.env`, archivos `.dmp`/`.dump`, copias de bases reales ni secretos.
- Los archivos SQL de instalación son para **instancia nueva de laboratorio**. Si existen roles/bases con los mismos nombres, no ejecutes el bootstrap.
- El replica set de MongoDB con 3 nodos sin autenticación se enlaza solo a `127.0.0.1`: **no usar públicamente**.
- Cassandra viene con `SimpleStrategy` y factor 1 para un nodo de práctica; esto no demuestra replicación distribuida Cassandra.

## Publicar en GitHub

Una vez creado un repositorio **privado** vacío llamado `MypeMarketingAI-BaseDatos2`, abre una terminal en esta carpeta:

```bash
git init
git add .
git commit -m "Segundo entregable: bases de datos y pruebas"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/MypeMarketingAI-BaseDatos2.git
git push -u origin main
```

Sustituye `TU_USUARIO` por tu usuario. Si el repositorio ya tiene un README inicial, revisa y fusiona antes de hacer push. **No publiques sin autorización del equipo.** En GitHub, abre la pestaña **Actions** y revisa el resultado real de cada job.
