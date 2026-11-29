# Simply DJ · Beta 1

Un reproductor sencillo para escuchar tu música mientras trabajas. App nativa para **macOS 14 Sonoma o posterior**, con binario universal Intel y Apple Silicon.

## Descargar

**[Descargar Simply DJ Beta 1 para Mac](https://github.com/Leostop/Simply-DJ-Downloads/releases/download/v0.2.0-beta.1/Simply-DJ-0.2.0-beta.1-universal.zip)**

[Instalación](INSTALL.md) · [Prueba de 10 minutos](TESTING.md) · [Problemas conocidos](KNOWN-ISSUES.md) · [Reportar un problema](https://github.com/Leostop/Simply-DJ-Downloads/issues/new/choose)

Descargar la app no requiere una cuenta de GitHub. El archivo correcto termina en **universal.zip**. Los enlaces automáticos «Source code» de GitHub contienen la documentación de este repositorio, no la app.

**Beta con firma local, sin notarización de Apple.** macOS puede bloquear la primera apertura. Lee la guía antes de instalarla; no se pide desactivar Gatekeeper ni ejecutar comandos de Terminal. Si prefieres una app firmada con Developer ID y notarizada, espera a una distribución posterior. [Guía de Apple](https://support.apple.com/es-cl/102445).

## Qué puedes probar

- Biblioteca local, búsqueda, portadas, favoritos y controles de reproducción.
- Lista, Aleatorio sin repeticiones durante la vuelta y Similares mediante metadatos existentes.
- Mezcla suave de 0–12 segundos, ecualizador de diez bandas y presets.
- MP3, M4A/AAC, WAV, AIFF, FLAC y ALAC; MP4 con audio compatible.
- WMA sin DRM y MP3 recuperables mediante decodificación local incluida.
- Biblioteca y ecualizador ocultables para dejar una ventana compacta.

La música se lee desde las carpetas que elijas. No se modifican etiquetas ni canciones. WMA y MP3 que lo necesitan usan una caché ALAC separada y limitada. No hay cuentas de la app, telemetría ni envío de audio. [Privacidad](PRIVACY.md).

## Estado de esta beta

Beta 1 contiene la app **0.2.0**. El motor se ha probado en un Mac Intel con Sonoma, una biblioteca de unas 8.650 canciones y 20 grupos de pruebas automatizadas sin fallos. Se comprobaron reproducción, búsqueda, desplazamiento, EQ y crossfade. El binario incluye arm64, pero la escucha y la ventana en un Mac Apple Silicon físico están pendientes de validación por testers.

El trabajo pendiente incluye instalación en otros Mac, sesiones prolongadas, notarización y desconexión física de un disco de música. No se promete compatibilidad con todos los DAC o archivos dañados. [Límites completos](KNOWN-ISSUES.md).

Este repositorio publica descargas, guías y soporte de la beta. **El código de Simply DJ permanece privado.** El código abierto de los componentes de terceros se facilita por separado con sus licencias.

## Componentes de terceros

Simply DJ utiliza los programas separados FFmpeg/ffprobe 8.1.2, bajo LGPL 2.1 o posterior, sin GPL/nonfree/red. [Fuentes exactas de FFmpeg](https://github.com/Leostop/Simply-DJ-Downloads/releases/download/v0.2.0-beta.1/ffmpeg-8.1.2.tar.xz), [avisos y receta de compilación](ThirdParty/FFmpeg/NOTICE.md), [licencia](ThirdParty/FFmpeg/COPYING.LGPLv2.1). Las fuentes están alojadas junto a la descarga de la app. [FFmpeg oficial](https://ffmpeg.org).

Puedes comprobar la integridad de las descargas con el archivo SHA256SUMS.txt de la [release](https://github.com/Leostop/Simply-DJ-Downloads/releases/tag/v0.2.0-beta.1). `manifest.json` identifica la versión y los hashes del paquete.
