# Laboratorio local TEMPORAL: tres procesos MongoDB sin autenticacion, exclusivamente 127.0.0.1.
# Puertos dedicados 27117/27118/27119; NO ejecutarlos en red publica/produccion.
$ErrorActionPreference='Stop'
$mongod=(Get-Command mongod -ErrorAction Stop).Source
$root=Join-Path $PSScriptRoot 'datos_locales'
$ports=27117,27118,27119
foreach($port in $ports){
 $dir=Join-Path $root "nodo_$port"
 New-Item -ItemType Directory -Path $dir -Force | Out-Null
 $log=Join-Path $dir 'mongod.log'
 $args=@('--replSet','mypeRS','--bind_ip','127.0.0.1','--port',"$port",'--dbpath',('"'+$dir+'"'),'--logpath',('"'+$log+'"'),'--logappend')
 $p=Start-Process -FilePath $mongod -ArgumentList $args -WindowStyle Hidden -PassThru
 Write-Host "Nodo $port iniciado en PID $($p.Id). Verificar que no haya servicios previos en el puerto."
}
Write-Host 'Ejecute 02_iniciar_replset.js con mongosh conectado a 127.0.0.1:27117.'
