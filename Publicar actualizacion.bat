@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

echo Tomando los datos actuales de Precios Celus (Panel)...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0actualizar-datos.ps1"
if errorlevel 1 (
  echo.
  echo Hubo un error al generar los datos. No se subio nada.
  pause
  exit /b 1
)

echo.
echo Subiendo los datos nuevos a GitHub...
git add -A
git commit -m "Actualizacion de datos (precios y stock)"
git push origin main

echo.
echo Listo. La otra persona solo tiene que recargar la pagina para ver los datos nuevos.
pause
