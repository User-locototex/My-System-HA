param([string]$Service='localhost:1521/XEPDB1')
$ErrorActionPreference='Stop'
$par=Join-Path $PSScriptRoot 'export.par'
& expdp "mype_owner@$Service" "parfile=$par"
if($LASTEXITCODE -ne 0){throw 'Data Pump export error, revisar log en el servidor Oracle'}
Write-Host 'Export terminado. Verificar .dmp y log en DIRECTORY del servidor Oracle (no en la carpeta local).'
