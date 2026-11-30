# Changelog — Lingua (Windows)

Las versiones se documentan aquí y en las notas de release de GitHub; no se muestran en el nombre de la app.

## Corrección — Google Translate 429 (2026-11-29)

- `_google_translate` ahora limita la frecuencia de peticiones (mínimo 0,15 s), reintenta con espera exponencial ante 429/5xx y usa caché por texto e idiomas.
- Evita el error «Google Translate no respondió: HTTP Error 429: Too Many Requests».

## Mejora — Nombre incremental al guardar (2026-11-28)

- Al guardar el video se sugiere `lingua-translated1.mp4`, `lingua-translated2.mp4`, etc.
- El selector de guardado usa ese nombre y el enlace de descarga también.

## V2

- Interfaz con motor de traducción configurable (Google Translate, Argos Translate y Qwen3/Ollama).
- Se elimina la etiqueta de versión del pie de la interfaz.

## V1

- Primera versión de escritorio: transcripción local con faster-whisper, traducción de subtítulos y video final con subtítulos incrustados.
