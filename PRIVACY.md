# Privacidad de la beta

La app funciona localmente, sin cuentas, servicios de recomendaciones conectados, telemetría ni peticiones de red del MVP. No envía archivos de audio ni metadatos a un proveedor. GitHub gestiona la descarga y los reportes públicos según sus propias políticas; macOS puede realizar sus comprobaciones de seguridad.

La app accede a las carpetas de música que elijas mediante el selector de macOS. No sigue enlaces simbólicos y excluye ocultos/AppleDouble. No reescribe etiquetas, mueve canciones ni modifica el contenido de los originales.

El índice SQLite, historial de hasta 2.000 reproducciones, favoritos, ajustes y permisos persistentes de carpetas se guardan en `~/Library/Application Support/Simply DJ/`. Allí también se guarda una caché ALAC acotada para archivos que necesiten compatibilidad. El índice contiene rutas y metadatos locales; no se publica automáticamente.

No hay actualizaciones automáticas: descarga manualmente una nueva release cuando quieras probarla. No necesitas conceder acceso total al disco para empezar; selecciona únicamente la carpeta de música que quieras usar.

Reportar un problema en GitHub es opcional y público. No adjuntes tu biblioteca, canciones, contraseñas o información personal. Revisa y recorta las capturas antes de publicarlas.
