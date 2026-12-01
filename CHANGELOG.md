# Cambios

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/); versiones con
[versionado semántico](https://semver.org/lang/es/). Se registran los cambios visibles para quien usa el conector
(herramientas, parámetros, campos de los resultados, límites y documentos públicos). El contenido de la biblioteca
—leyes, reformas y precedentes— se actualiza de forma continua y no genera una versión.

## Repositorio — 2026-12-01 (sin cambio del servidor)

- Licencia del repositorio: MIT.
- `ejemplos/` en lugar de `examples/`: un script con `curl` y otro con Python sin dependencias, y las respuestas de
  las nueve herramientas consultadas otra vez el 2026-12-01.
- `README.md` con la forma vigente de conectarlo en Claude, Claude Code, ChatGPT y Cursor, y un resumen en inglés;
  `LISTADOS.md` con los pasos de alta en los directorios.

## [1.6.1] — 2026-11-17

### Cambiado

- La guía del servidor (recurso «cómo empezar») se acortó por debajo de 6,000 caracteres.

### Corregido (2026-11-20, sin cambio de versión)

- `verificar_citas`: una transcripción literal anunciada con «Conforme al artículo…», «En términos del artículo…» o
  «De acuerdo al artículo…» salía en ámbar; ahora sale en verde. Una palabra cambiada sigue en rojo.

## 1.6.0 — 2026-11-16

### Cambiado

- Nombre público: «Biblioteca fiscal de Cumplida · edición abierta (gratuita)» / «Cumplida Tax Library — Open Edition
  (free)».
- Resultados neutros: cada resultado trae `atribucion`, `aviso_legal`, `como_citar`, `fuente_oficial`, `vigencia` y
  `consultado_el`, sin texto promocional ni instrucciones al modelo, también en el mensaje del límite diario.
- `url` sólo apunta a páginas que publica cumplida.com; para lo demás es `null` y quedan `fuente_oficial` y
  `como_citar`.

### Agregado

- Aviso de que la información no constituye asesoría fiscal ni legal, en cada resultado y en las instrucciones del
  servidor.
- Detección de consultas en otro idioma: la respuesta explica cómo repetirlas en español.
- Términos de uso y aviso de privacidad en inglés; página de soporte en español e inglés.
- Ícono de 512 × 512 en `server.json`, `serverInfo.icons` y la tarjeta del servidor.
- CORS: `OPTIONS /mcp` responde 204 con `Access-Control-Allow-Origin: *` y expone `Mcp-Session-Id`.

[1.6.1]: https://github.com/Cumplida/biblioteca-fiscal-mcp/releases/tag/v1.6.1
