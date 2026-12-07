param([string]$Uri='mongodb://127.0.0.1:27017')
$ErrorActionPreference='Stop'
$base=Join-Path $PSScriptRoot '..\backups\mongodb'
New-Item -ItemType Directory -Path $base -Force | Out-Null
$archive=Join-Path $base ('mype_'+(Get-Date -Format 'yyyyMMdd_HHmmss')+'.archive.gz')
& mongodump --uri "$Uri" --db mype_marketing_ai --archive="$archive" --gzip
if ($LASTEXITCODE -ne 0) { throw 'mongodump fallo' }
Get-FileHash -Algorithm SHA256 -LiteralPath $archive
Write-Host "Respaldo generado: $archive. Restaurarlo en destino aislado con 11_restore.ps1"
