Write-Host "================================="
Write-Host "AUDITORIA ESTATICA IEEE 1028"
Write-Host "================================="

$errores = 0

Write-Host ""
Write-Host "1. Verificando compilacion..."

dotnet build DemoAuditApp

if ($LASTEXITCODE -ne 0)
{
Write-Host "ERROR: El proyecto no compila"
$errores++
}

Write-Host ""
Write-Host "2. Buscando int.Parse..."

$parse = Get-ChildItem -Recurse -Filter *.cs |
Select-String "int.Parse"

if ($parse)
{
Write-Host "RIESGO: Uso de int.Parse detectado"
$errores++
}

Write-Host ""
Write-Host "3. Buscando Console.ReadLine..."

$readline = Get-ChildItem -Recurse -Filter *.cs |
Select-String "Console.ReadLine"

if ($readline)
{
Write-Host "RIESGO: Entrada de usuario encontrada"
$errores++
}

Write-Host ""
Write-Host "4. Verificando README..."

if (!(Test-Path README.md))
{
Write-Host "RIESGO: README.md no existe"
$errores++
}

Write-Host ""
Write-Host "5. Buscando bloques try-catch..."

$trycatch = Get-ChildItem -Recurse -Filter *.cs |
Select-String "catch"

if (!$trycatch)
{
Write-Host "RIESGO: No existe manejo de excepciones"
$errores++
}

Write-Host ""
Write-Host "Total de hallazgos: $errores"

if ($errores -gt 0)
{
Write-Host ""
Write-Host "AUDITORIA FALLIDA"
exit 1
}

Write-Host ""
Write-Host "AUDITORIA EXITOSA"
exit 0
