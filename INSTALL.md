# Instalar Simply DJ Beta 1

Requiere macOS 14 Sonoma o posterior. El paquete contiene Intel y Apple Silicon; la validación física inicial se realizó en Intel.

1. Descarga **Simply-DJ-0.2.0-beta.1-universal.zip** desde la sección Releases de este repositorio.
2. Abre el ZIP. Dentro de la carpeta «Simply DJ Beta 1» encontrarás la app y una guía de inicio.
3. Arrastra **Simply DJ.app** a Aplicaciones o a una carpeta tuya. Si ya tienes Simply DJ abierto, ciérralo antes de reemplazarlo.
4. Abre la app. Si macOS solo avisa que se descargó de Internet, revisa el origen y decide si quieres abrirla.
5. Pulsa **Elegir carpeta…** o **⌘O**, selecciona una carpeta de música y espera el escaneo. Permite acceso a esa carpeta o volumen si macOS lo solicita.
6. Haz doble clic en una canción y ajusta el volumen. Empieza con el ecualizador Plano y un volumen moderado.

La carpeta puede estar en el Mac o en un disco externo. No tiene que llamarse MUSICA. No hace falta instalar Swift, Xcode, Homebrew ni FFmpeg.

## Si macOS bloquea la apertura

Esta beta tiene firma local ad hoc. **No tiene Developer ID ni está notarizada por Apple.** Solo continúa si elegiste descargar esta beta y confías en su origen.

Después de intentar abrirla, ve a **Ajustes del Sistema → Privacidad y seguridad**. Si aparece el aviso correspondiente a Simply DJ, Apple permite autorizar esa app mediante **Abrir de todos modos**, y confirmar de nuevo la apertura. Es una decisión manual de cada tester. [Instrucciones oficiales de Apple](https://support.apple.com/es-cl/102445).

No desactives Gatekeeper ni borres atributos de seguridad con comandos. Si el aviso dice que contiene malware, que está dañada o que el paquete fue modificado, detente y reporta el texto exacto. No uses esta guía para ignorar esos avisos. Un Mac gestionado por una empresa puede impedir instalar esta beta.

## Actualizar y conservar datos

Cierra la app y reemplaza únicamente Simply DJ.app. La biblioteca indexada, favoritos, historial, ajustes y caché están en `~/Library/Application Support/Simply DJ/`. No borres esa carpeta al actualizar. La beta usa los mismos datos de la versión 0.2.0; no ofrece downgrade a esquemas futuros.

Si una carpeta aparece sin acceso, vuelve a seleccionarla con ⌘O. El escaneo es de solo lectura. La caché compatible se guarda en el Mac, separada de los originales.

## Si no suena

Comprueba Play/pausa, el volumen de la app y **Ajustes del Sistema → Sonido → Salida**. Selecciona el equipo por el que quieres escuchar y revisa su volumen, silencio y conexiones. Si solo un DAC USB deja de sonar, comprueba si el audio funciona con los altavoces del Mac; reconectar únicamente el DAC ayudó en una prueba local. No se atribuye ese caso a un defecto confirmado de la app.

No desconectes un disco de música para reiniciar un DAC. Si sigue fallando, reporta el modelo del equipo, macOS y si ocurre también con otra app. No cambies ajustes globales de seguridad.
