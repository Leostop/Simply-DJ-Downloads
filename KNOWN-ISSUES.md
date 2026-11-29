# Estado y límites de Beta 1

| Aspecto | Estado |
|---|---|
| Intel / Sonoma | Reproducción y ventana comprobadas en macOS 14.8.4 |
| Apple Silicon | Binario arm64 incluido; escucha y UI en equipo físico pendientes |
| Firma / primera apertura | Firma local ad hoc; sin Developer ID ni notarización; puede requerir autorización manual |
| Otros Mac y versiones de macOS | Instalación desde descarga y compatibilidad pendientes de pruebas |
| WMA | WMAv2 comprobado; decoders WMA adicionales incluidos sin corpus físico equivalente; DRM no compatible |
| MP3 dañados | Algunos se pueden reproducir omitiendo tramas ilegibles; no se reconstruye audio ausente |
| MP4 | Solo si AVAudioFile puede abrir su pista de audio |
| Caché compatible | ALAC 24 bits; 1 GiB total, 256 MiB por canción, 120 s por conversión; archivos que excedan límites se omiten |
| Crossfade | Potencia constante, 0–12 s; depende de que la siguiente canción esté preparada a tiempo |
| Álbumes | Orden de lista sin mezcla; no se promete gapless sample-perfect |
| Ecualizador | Protección conservadora y limitador; puede reducir el nivel; no garantiza cero picos intersample |
| SSD | Pérdida de carpeta aislada probada; expulsión física del disco de música pendiente |
| DAC USB | Se recuperó un caso de silencio/ruido reconectando el DAC; no se ha establecido una causa de software |
| Análisis musical | No hay análisis de BPM/tonalidad; Similares usa solamente metadatos disponibles |
| Funciones futuras | No hay streaming, normalización LUFS, modo exclusivo/bit-perfect ni API activa |

Se ejecutaron 20 grupos de pruebas automatizadas y pruebas reales de motor/ventana sobre la base 0.2.0. El empaquetado Beta 1 modifica identificadores de canal y avisos de distribución; no cambia el motor. Las pruebas locales no garantizan el comportamiento de todas las combinaciones de Mac, DAC y biblioteca.

Los seis archivos sin muestras recuperables observados en la biblioteca de desarrollo se omiten con explicación. No son una lista de seis archivos universales: cualquier biblioteca puede contener otros daños.
