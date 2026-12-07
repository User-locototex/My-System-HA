# Replicacion asincrona de MongoDB: demostracion local

Se incluyen 4 scripts. Solo laboratorio Windows con `mongod` + `mongosh` en PATH. Los puertos son **27117-27119**, el bind **127.0.0.1**, y se usan tres directorios de datos distintos. No hay autenticacion en este laboratorio y no es apto para exponer a Internet.

1. `powershell -File .\mongodb\replica\01_iniciar_tres_nodos.ps1`
2. `mongosh "mongodb://127.0.0.1:27117/?directConnection=true" --file mongodb/replica/02_iniciar_replset.js`
3. Verificar que hay PRIMARY y 2 SECONDARY con `rs.status()`; anotar fecha/version/nodos.
4. `mongosh "mongodb://127.0.0.1:27117,127.0.0.1:27118,127.0.0.1:27119/?replicaSet=mypeRS" --file mongodb/replica/03_demostrar_replicacion.js`
5. `mongosh "mongodb://127.0.0.1:27118/?directConnection=true&readPreference=secondary" --file mongodb/replica/04_verificar_secundario.js`
6. Repetir el paso 5 si el dato todavia no llega: la replicacion es asincrona. Guardar capturas de PRIMARY/SECONDARY y documento replicado. No confundir esta prueba de laboratorio con una arquitectura productiva.

No ejecutar sobre un cluster existente. Si falla el puerto, revisar servicios existentes; **no borrar carpetas o bases sin un backup**. Para detener los procesos usar controles normales de servicio o finalizar solo los PID creados por el paso 1.

Fuente: https://www.mongodb.com/docs/manual/replication/
