# Precios Celus (versión compartida)

Versión **pública y de solo lectura** de la calculadora de cuotas con tarjeta
de crédito (Precios Celus), publicada con GitHub Pages para que otra persona
la use desde cualquier lugar.

- No se pueden cargar Excel ni cambiar la configuración (solo lectura).
- Los datos (planes, celulares y artículos) vienen en `datos.json` y
  `datos.js`, y se actualizan solos al recargar la página.

## Cómo actualizar los datos

En la PC madre (la del local), con el Panel corriendo:

1. Cargá la planilla de precios y el informe de stock nuevos en la app del local
   (así el Panel guarda los datos frescos).
2. Doble clic en `Publicar actualizacion.bat`.

Ese archivo toma los datos del Panel, regenera `datos.json` y `datos.js`,
y los sube a GitHub. La otra persona recarga la página y ve los datos nuevos.

## Archivos

- `index.html` — la calculadora.
- `datos.json` / `datos.js` — los datos del local.
- `xlsx.full.min.js` — librería para leer Excel (se deja por compatibilidad).
- `actualizar-datos.ps1` — genera `datos.json` y `datos.js` desde el Panel.
- `Publicar actualizacion.bat` — atajo: actualiza y sube a GitHub.
- `robots.txt` — pide a los buscadores que no la indexen.

