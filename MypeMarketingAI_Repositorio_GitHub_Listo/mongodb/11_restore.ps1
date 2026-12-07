param([Parameter(Mandatory=$true)][string]$Archive,[string]$Uri='mongodb://127.0.0.1:27017')
$ErrorActionPreference='Stop'
if (-not (Test-Path -LiteralPath $Archive -PathType Leaf)) { throw 'No existe el archivo' }
# PROTECCION: detenerse si destino tiene documentos; no sobreescribe ni borra.
$check='const d=db.getSiblingDB("mype_marketing_restore"); const names=d.getCollectionNames(); if(names.some(n=>d.getCollection(n).countDocuments({})>0)) {print("DESTINO NO VACIO");quit(42);} print("DESTINO VACIO");'
& mongosh "$Uri" --quiet --eval $check
if ($LASTEXITCODE -ne 0) { throw 'El destino de ensayo contiene datos o no pudo verificarse' }
& mongorestore --uri "$Uri" --archive="$Archive" --gzip '--nsFrom=mype_marketing_ai.*' '--nsTo=mype_marketing_restore.*' --stopOnError
if ($LASTEXITCODE -ne 0) { throw 'mongorestore fallo' }
& mongosh "$Uri" --quiet --eval 'const d=db.getSiblingDB("mype_marketing_restore");printjson({campanas:d.campanas.countDocuments({}),publicaciones:d.publicaciones.countDocuments({}),resultados:d.resultados_diarios.countDocuments({})})'
if ($LASTEXITCODE -ne 0) { throw 'Fallo consulta al destino restaurado' }
