Write-Host "================================="
Write-Host "AUDITORIA ESTATICA IEEE 1028"
Write-Host "================================="

$errores = 0

dotnet build

if ($LASTEXITCODE -ne 0)
{
    Write-Host "Build falló"
    $errores++
}

$parse = Get-ChildItem -Recurse -Filter *.cs |
Select-String "int.Parse"

if ($parse)
{
    Write-Host "Uso inseguro de int.Parse detectado"
    $errores++
}

$readline = Get-ChildItem -Recurse -Filter *.cs |
Select-String "Console.ReadLine"

if ($readline)
{
    Write-Host "Entrada de usuario detectada"
    $errores++
}

if (!(Test-Path README.md))
{
    Write-Host "README.md inexistente"
    $errores++
}

if ($errores -gt 0)
{
    Write-Host "AUDITORIA FALLIDA"
    exit 1
}

Write-Host "AUDITORIA EXITOSA"
exit 0