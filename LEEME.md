# MTC Match Desk v7 — catálogo visual

Interfaz para el videojuego Roblox Multicrew Tank Combat. Conserva los componentes y datos del motor de v6, fijado a la revisión `8c83e028b4362f0f31d0ef60b1c295dd9634bf1f`. No altera fórmulas, escalas, mapas ni proveedores de datos. No es para uso fuera de Roblox.

## Actualizar v6 (recomendado)

Detén el servidor v6 con Ctrl+C. Extrae esta carpeta junto a `mtc-match-desk-v6`. Desde una terminal abierta en `mtc-match-desk-v7`:

```bash
bash actualizar.sh "/home/trax/Imágenes/mtc-match-desk-v6/app"
```

Cambia la ruta si instalaste v6 en otro lugar. El script comprueba la revisión, guarda el archivo de interfaz y la compilación anterior en una carpeta `.md7-backup.*` junto a `app`, sustituye únicamente `src/views/Desktop.tsx` y compila con las dependencias existentes. Ante un fallo de compilación recupera la interfaz y el build anteriores. Necesita Internet para el catálogo original durante el build. No ejecuta npm install ni requiere sudo.

Si compila correctamente, inicia desde la carpeta original v6 con `bash iniciar.sh` o desde v7 con:

```bash
bash iniciar.sh "/home/trax/Imágenes/mtc-match-desk-v6/app"
```

Abre http://127.0.0.1:8888/es-ES. Si el navegador conserva archivos antiguos, recarga con Ctrl+Shift+R.

## Instalación independiente (opcional)

Si todavía no tienes v6, ejecuta `bash instalar.sh` y luego `bash iniciar.sh`. Requiere Git, Node.js 22+, npm, conexión y espacio. El instalador no sobrescribe una instalación existente.

## Cambios

- Catálogo visual con búsqueda por nombre exacto del perfil de MTC, recuento de municiones y selección en un clic.
- Lista visual de municiones compatibles con el perfil, búsqueda y etiqueta de carga cuando el nombre original la contiene; las siglas se conservan. El icono es ilustrativo, no una reproducción exacta de la munición. No se atribuyen características que el catálogo no proporciona ni se recomienda una munición universal: selecciona el nombre que aparece en el juego.
- Imágenes del juego referenciadas para seis modelos (M109, M109A6, 2S19, 2S7, BM-21 Grad, M270) con alias conocidos. Los demás perfiles usan una silueta genérica identificada como tal. Si una imagen remota falla, se usa la silueta. El catálogo de perfiles no se limita a esos seis.
- Tema oscuro/claro, mapa más grande dentro de la altura disponible, modo amplio, resultados legibles. Se mantiene la vista móvil original.
- No se recorta el mapa ni se modifican sus coordenadas: las bandas vacías que provienen de la imagen original se conservan.

## Fuentes y licencias

Código original: Astrid / grand-hawk, licencia MIT (incluida): https://github.com/grand-hawk/artillery-calculator

Imágenes remotas de la wiki de MTC, que indica CC BY-NC 4.0: https://multicrew.wiki/mtc/vehicles

Galerías verificadas: https://multicrew.wiki/mtc/vehicles/m109, https://multicrew.wiki/mtc/vehicles/m109a6, https://multicrew.wiki/mtc/vehicles/2s19-msta-s, https://multicrew.wiki/mtc/vehicles/2s7-pion, https://multicrew.wiki/mtc/vehicles/bm-21-grad, https://multicrew.wiki/mtc/vehicles/m270-mlrs. No se incluyen sus binarios en el ZIP. Uso personal no comercial; revisar licencias antes de redistribuir.

## Validación y límites

Se comprobó sintaxis TSX y Bash. No se realizó el build completo con Next.js ni se verificó visualmente en un navegador real; dependen de la instalación local y los servicios remotos. Las imágenes requieren conexión. No se garantiza que el catálogo del repositorio coincida con todos los cambios posteriores de Roblox. La interfaz utiliza el motor existente sin cambios.
