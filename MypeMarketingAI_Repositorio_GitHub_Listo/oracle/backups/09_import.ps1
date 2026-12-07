param([string]$Service='localhost:1521/XEPDB1')
$ErrorActionPreference='Stop'
$par=Join-Path $PSScriptRoot 'import.par'
& impdp "mype_restore@$Service" "parfile=$par"
if($LASTEXITCODE -ne 0){throw 'Data Pump import error, revisar log y permisos'}
Write-Host 'Import terminado. Conectar como MYPE_RESTORE y ejecutar 04_verify.sql contra el destino.'
