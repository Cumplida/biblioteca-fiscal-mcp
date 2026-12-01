# Ejemplos

Dos scripts sin dependencias que llaman al conector `https://mcp.cumplida.com/mcp`. No piden cuenta ni llave.

| Archivo | Qué hace | Cómo correrlo |
| --- | --- | --- |
| [`llamar.sh`](llamar.sh) | Con `curl`: lee el artículo 27 de la LISR como regía en marzo de 2023 (`leer_disposicion`) y busca criterios de PRODECON sobre la devolución del saldo a favor de IVA (`buscar_jurisprudencia`). | `sh ejemplos/llamar.sh` |
| [`llamar.py`](llamar.py) | Con Python 3.8 o posterior y su biblioteca estándar: abre la sesión (`initialize`), busca la disposición vigente al 30 de junio de 2026 sobre el plazo de una visita domiciliaria (`normativa_vigente`) y la lee completa por su `version_id` (`leer_disposicion`). | `python3 ejemplos/llamar.py` |

[`respuestas/`](respuestas/) guarda una respuesta real de cada una de las nueve herramientas, consultada el
2026-12-01 (versión 1.6.1), con los textos largos recortados. Son el campo `structuredContent` del resultado; el mismo
resultado trae en `content` un texto legible para el modelo.
