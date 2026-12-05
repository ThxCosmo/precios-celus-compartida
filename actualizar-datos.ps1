# Regenera datos.json y datos.js (version publicada) desde los datos que
# la calculadora Precios Celus tiene guardados en el Panel (la PC madre).
#
# Uso: doble clic en "Publicar actualizacion.bat", o bien:
#   powershell -NoProfile -ExecutionPolicy Bypass -File actualizar-datos.ps1
$ErrorActionPreference = "Stop"

$destino = $PSScriptRoot
$panelDir = Join-Path (Split-Path $destino -Parent) "Panel-APP\datos"
$panel = Join-Path $panelDir "precios.json"
$archivosPath = Join-Path $panelDir "excel\archivos.json"

if (-not (Test-Path -LiteralPath $panel)) {
    Write-Host "No encuentro el archivo de datos del Panel:" $panel -ForegroundColor Red
    exit 1
}

$j = Get-Content -Raw -LiteralPath $panel -Encoding UTF8 | ConvertFrom-Json
if (-not $j.planes -or -not $j.celulares) {
    Write-Host "El archivo del Panel no tiene planes ni celulares." -ForegroundColor Red
    exit 1
}

$precioNombre = ""
$precioFecha = $null
$stockNombre = ""
$stockFecha = $null
if (Test-Path -LiteralPath $archivosPath) {
    try {
        $a = Get-Content -Raw -LiteralPath $archivosPath -Encoding UTF8 | ConvertFrom-Json
        if ($a.precios) { $precioNombre = $a.precios.nombre; $precioFecha = $a.precios.fecha }
        if ($a.stock)   { $stockNombre = $a.stock.nombre; $stockFecha = $a.stock.fecha }
    } catch {}
}

$candidatas = @()
$candidatas += (Get-Item -LiteralPath $panel).LastWriteTime
foreach ($f in @($precioFecha, $stockFecha)) {
    if ($f) { try { $candidatas += [datetime]::Parse($f) } catch {} }
}
$fechaDt = ($candidatas | Sort-Object | Select-Object -Last 1)
$fechaIso = $fechaDt.ToString("yyyy-MM-ddTHH:mm:ss")
$fechaTexto = $fechaDt.ToString("dd/MM/yyyy HH:mm")

$fuente = [ordered]@{
    precios      = $precioNombre
    preciosFecha = $precioFecha
    stock        = $stockNombre
    stockFecha   = $stockFecha
    planes       = @($j.planes).Count
    celulares    = @($j.celulares).Count
    articulos    = @($j.articulos).Count
}

$obj = [ordered]@{
    fecha      = $fechaIso
    fechaTexto = $fechaTexto
    fuente     = $fuente
    datos      = [ordered]@{
        planes     = $j.planes
        celulares  = $j.celulares
        articulos  = $j.articulos
    }
}

$json = $obj | ConvertTo-Json -Depth 30 -Compress
$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $destino "datos.json"), $json, $utf8)
[System.IO.File]::WriteAllText((Join-Path $destino "datos.js"), ("window.DATOS_COMPARTIDOS = " + $json + ";" + "`n"), $utf8)

Write-Host ""
Write-Host "Datos generados:" -ForegroundColor Green
Write-Host "  Planes:    " @($j.planes).Count
Write-Host "  Celulares: " @($j.celulares).Count
Write-Host "  Articulos: " @($j.articulos).Count
Write-Host "  Fecha:     " $fechaTexto
Write-Host ""
