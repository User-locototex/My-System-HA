param([Parameter(Mandatory=$true)][string]$BackupFile,[string]$HostName='127.0.0.1',[int]$Port=5432,[string]$User='postgres')
$ErrorActionPreference='Stop'
if(-not(Test-Path -LiteralPath "$BackupFile" -PathType Leaf)){throw 'Archivo inexistente'}
# createdb falla si la BD de ensayo existe. No usa --clean ni --drop.
& createdb -h $HostName -p $Port -U $User -T template0 mype_marketing_restore
if($LASTEXITCODE -ne 0){throw 'mype_marketing_restore ya existe o no pudo crearse'}
& pg_restore -h $HostName -p $Port -U $User -d mype_marketing_restore --no-owner --no-acl --single-transaction --exit-on-error "$BackupFile"
if($LASTEXITCODE -ne 0){throw 'Error al restaurar; destino queda para revisar'}
& psql -X -h $HostName -p $Port -U $User -d mype_marketing_restore -v ON_ERROR_STOP=1 -f (Join-Path $PSScriptRoot '04_verify.sql')
if($LASTEXITCODE -ne 0){throw 'La verificacion tras restore fallo'}
Write-Host 'Restauracion sobre mype_marketing_restore completa; comparar conteos originales.'
