# Changelog — RS Video Translator (Windows)

Las versiones se documentan aquí y en las notas de release de GitHub; no se muestran en el nombre de la app.

Versión actual: **v8** (2026-12-03).

## Mejora — Pie de página más grande (2026-12-03)

- El pie de página pasa de 9 px a 11 px (~20 % más grande) para que se lea mejor.
- El texto del motor de voz y el enlace de apoyo se ajustan a 12 px para que se vean del mismo tamaño que el texto en mayúsculas.
- Los tres textos se alinean en columnas del mismo ancho y con el mismo borde superior.
- El enlace de apoyo muestra «Si te gusta, apóyanos» y debajo «Donar / Apoyar El Proyecto ♥».
- No cambia la versión ni la revisión: se mantiene **v8**.

## Mejora — Icono RS-VT en negro con letra azul bold (2026-12-03)

- Icono de Windows y favicon: fondo negro, letras **RS-VT** en azul `#5aa2ff` con tipografía Arial Black (bold) y tamaño ajustado para que se lean bien en 16×16.
- Se añade `static/rsvt-dark.ico`, usado por el acceso directo del escritorio.

## Mejora — Renombrado a RS Video Translator (2026-12-02)

- La app se llama ahora **RS Video Translator** en título, marca y documentación; el icono usa la marca corta **RS-VT**.
- El script de arranque pasa a ser `start-rsvt.ps1`, con `start-rsvt.vbs` para abrir con doble clic sin ventana de PowerShell; la carpeta de trabajo es `~/Downloads/RS Video Translator Windows/datos`.
- Los vídeos guardados se sugieren como `rsvt-translated1.mp4`, `rsvt-translated2.mp4`, etc.
- Se mantienen las claves internas de almacenamiento por compatibilidad; los repositorios de GitHub conservan su nombre anterior.

## Corrección — Doblaje colgado al renderizar (2026-12-02)

- `pyttsx3.runAndWait()` se colgaba al encadenar varias frases desde el hilo de Flask (la segunda frase nunca terminaba).
- Se sustituye por SAPI directo (`win32com`), con `CoInitialize`/`CoUninitialize` y escritura síncrona del WAV. Añadida `pywin32` a `requirements.txt`.
- Verificado con las voces Zira y David: ambas generan una pista de 5 s con audio.

## Mejora — Identificar la voz original para el doblaje (2026-12-02)

- Se detecta automáticamente si la voz original es masculina o femenina (análisis de tono de hasta 2 minutos) y se muestra en la sección de doblaje.
- La opción **Automática** elige una voz instalada del mismo género; el usuario puede elegir otra voz de la lista.
- Si no se puede detectar, se indica y se usa la primera voz instalada.

## Mejora — Copiar texto y descargar SRT como en iOS (2026-12-02)

- **Copy translated text**: copia al portapapeles todas las líneas traducidas (incluidas las editadas), una por línea.
- **Download subtitles (.srt)**: genera un archivo SRT con tiempos `HH:MM:SS,mmm` y nombre incremental `subtitles1.srt`, `subtitles2.srt`, etc.
- Ambos botones están disponibles en cuanto termina la traducción, sin necesidad de renderizar el video.

## Mejora — Colores de letra como en iOS (2026-11-29)

- Paletas rápidas para el color del texto (blanco, amarillo, azul claro, verde, naranja, rosa) y para el fondo (negro, gris, marino, rojo, amarillo, blanco).
- Selector de color personalizado y campo de código hexadecimal, sincronizados con la vista previa y con el video final.

## Corrección — Error 500 persistente de Google (2026-11-29)

- Cadena de respaldo: `clients5.google.com` → `translate.googleapis.com` → **MyMemory**.
- 4 rondas de reintentos con espera exponencial antes de usar el respaldo.
- Se mantiene el enrutamiento vía inglés cuando los idiomas de origen y destino no son inglés.

## Corrección — Google Translate 429 (2026-11-29)

- `_google_translate` ahora limita la frecuencia de peticiones (mínimo 0,15 s), reintenta con espera exponencial ante 429/5xx y usa caché por texto e idiomas.
- Evita el error «Google Translate no respondió: HTTP Error 429: Too Many Requests».

## Mejora — Nombre incremental al guardar (2026-11-28)

- Al guardar el video se sugiere `rsvt-translated1.mp4`, `rsvt-translated2.mp4`, etc.
- El selector de guardado usa ese nombre y el enlace de descarga también.

## V2

- Interfaz con motor de traducción configurable (Google Translate, Argos Translate y Qwen3/Ollama).
- Se elimina la etiqueta de versión del pie de la interfaz.

## V1

- Primera versión de escritorio: transcripción local con faster-whisper, traducción de subtítulos y video final con subtítulos incrustados.
