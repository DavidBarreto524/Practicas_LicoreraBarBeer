# GUIA: Pasos para agregar productos a la carta

Write-Host @"
========================================
  PASOS PARA AGREGAR PRODUCTOS
========================================

PASO 1: Reiniciar el Backend
-----------------------------
1. Ve a la terminal donde corre el backend
2. Presiona Ctrl+C para detenerlo
3. Ejecuta: .\mvnw.cmd spring-boot:run
4. Espera a ver: "Categorias creadas: 8"
   (Esto significa que las categorias se crearon automaticamente)

PASO 2: Agregar los Productos
------------------------------
Una vez el backend este corriendo con las categorias creadas:
1. Vuelve a esta terminal
2. Ejecuta: .\agregar_productos.ps1

PASO 3: Verificar
-----------------
Abre el navegador en: http://localhost:3000/carta
Deberas ver los 20 productos agregados!

========================================
"@ -ForegroundColor Cyan

Write-Host "`nEsperando a que reinicies el backend..." -ForegroundColor Yellow
Write-Host "Presiona ENTER cuando el backend este listo..." -ForegroundColor Yellow
Read-Host

Write-Host "`nAhora ejecutando script para agregar productos..." -ForegroundColor Green
.\agregar_productos.ps1
