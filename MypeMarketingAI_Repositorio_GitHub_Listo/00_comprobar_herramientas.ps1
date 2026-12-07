# Solo verifica comandos; no modifica configuraciones ni instala software.
$commands=@('psql','sqlplus','mongosh','mongod','mongodump','mongorestore','cqlsh','nodetool','python')
Write-Host 'MypeMarketing AI - disponibilidad de herramientas' -ForegroundColor Cyan
foreach($c in $commands){
  $x=Get-Command $c -ErrorAction SilentlyContinue
  if($null -eq $x){Write-Host "FALTA: $c" -ForegroundColor Yellow}
  else{Write-Host "OK: $c - $($x.Source)" -ForegroundColor Green}
}
Write-Host 'Este control no prueba conectividad ni servicios en ejecucion.'
