param([string]$HostName='127.0.0.1',[int]$Port=5432,[string]$User='postgres')
$ErrorActionPreference='Stop'
$folder=Join-Path $PSScriptRoot '..\..\backups\postgresql'
New-Item -ItemType Directory -Path $folder -Force | Out-Null
$out=Join-Path $folder ('mype_'+(Get-Date -Format 'yyyyMMdd_HHmmss')+'.dump')
& pg_dump -h $HostName -p $Port -U $User -d mype_marketing_ai -Fc -f "$out"
if($LASTEXITCODE -ne 0){throw 'pg_dump ha fallado'}
& pg_restore --list "$out" | Out-Null
if($LASTEXITCODE -ne 0){throw 'Archivo invalido'}
Get-FileHash -Algorithm SHA256 -LiteralPath "$out"
Write-Host "Backup: $out"
