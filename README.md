<p align="center">
  <img src="assets/icon-512.png" alt="Cumplida" width="96" height="96">
</p>

<h1 align="center">Biblioteca fiscal de Cumplida · edición abierta (gratuita)</h1>

<p align="center">
  Ley fiscal y jurisprudencia de México, vigentes a una fecha y listas para citar, por MCP.<br>
  Sólo lectura · sin cuenta ni llave · con límite de uso.
</p>

<p align="center">
  <a href="https://mcp.cumplida.com/mcp"><img alt="Servidor MCP" src="https://img.shields.io/badge/MCP-https%3A%2F%2Fmcp.cumplida.com%2Fmcp-1A2B4A"></a>
  <a href="https://registry.modelcontextprotocol.io/v0/servers?search=com.cumplida/biblioteca"><img alt="Registro oficial de MCP" src="https://img.shields.io/badge/registro%20MCP-com.cumplida%2Fbiblioteca-1A2B4A"></a>
  <a href="LICENSE"><img alt="Licencia CC BY 4.0" src="https://img.shields.io/badge/licencia-CC%20BY%204.0-1A2B4A"></a>
  <a href="README.en.md"><img alt="English" src="https://img.shields.io/badge/lang-English-1A2B4A"></a>
</p>

```
https://mcp.cumplida.com/mcp
```

**Qué es.** Un servidor MCP remoto (Streamable HTTP) que entrega la ley fiscal mexicana —leyes, reglamentos, la
Resolución Miscelánea Fiscal y sus anexos, las reglas de comercio exterior, seguridad social, antilavado y tratados—
cada disposición en su versión aprobada, con su publicación en el Diario Oficial de la Federación (DOF) y su vigencia;
con la fecha del hecho, el texto que regía ese día. Y los precedentes de la Suprema Corte, los Plenos, los Tribunales
Colegiados, el Tribunal Federal de Justicia Administrativa (TFJA) y PRODECON, con su vigencia, a quién obligan y su cita
formal.

**Para quién.** Contadores, fiscalistas, abogados y cualquier cliente MCP (Claude, ChatGPT, Cursor, VS Code u otro)
que necesite citar la ley fiscal mexicana con la versión correcta.

**Qué no hace.** No lee datos de ningún despacho ni de ningún contribuyente, no calcula impuestos y no es asesoría
fiscal ni legal: informa qué dice la norma y qué han resuelto los tribunales.

> **Lo que esta edición no tiene y sí tiene una cuenta de Cumplida.** Esta edición responde *qué dice la ley*. El
> [conector del despacho](https://github.com/Cumplida/conector-del-despacho), con la cuenta de cada persona, responde
> *qué pasa con los clientes del despacho*: la cartera conciliada contra el SAT, de dónde sale cada cifra con sus
> comprobantes, las observaciones con su evidencia, los [once criterios de auditoría del SAT](https://cumplida.com/criterios-de-auditoria-del-sat)
> frente a cada contribuyente, la materialidad, los proveedores en listas, la defensa de un acto con los plazos contados,
> el simulacro de auditoría y la estrategia. Para empezar: «Audite un contribuyente sin costo» en
> [cumplida.com](https://cumplida.com): un contribuyente sin costo, sin límite de tiempo; después, 14 días para toda la
> cartera, sin tarjeta. La conexión por MCP no va incluida en el plan sin costo: $490 al mes por persona conectada
> ([precios](https://cumplida.com/precios)). Cómo audita: [metodología](https://cumplida.com/metodologia) ·
> [informe de ejemplo](https://cumplida.com/informe-de-ejemplo).

Este repositorio documenta el servicio; el código del servidor no se publica.

## Contenido

- [Conectarlo](#conectarlo)
- [Herramientas](#herramientas) · [Prompts y recurso](#prompts-y-recurso)
- [Cómo es cada resultado](#cómo-es-cada-resultado)
- [Límites de uso](#límites-de-uso)
- [Edición abierta y conector del despacho](#edición-abierta-y-conector-del-despacho)
- [Cómo citar](#cómo-citar)
- [Términos, privacidad y soporte](#términos-privacidad-y-soporte)
- [Ejemplos](examples/) · [Cambios](CHANGELOG.md) · [Seguridad](SECURITY.md)

## Conectarlo

No pide cuenta, contraseña ni llave. Nombre local sugerido: `cumplida-biblioteca`.

### Claude (claude.ai y Claude Desktop)

Customize › Connectors › Add custom connector → `https://mcp.cumplida.com/mcp`.

### Claude Code

```bash
claude mcp add --transport http cumplida-biblioteca https://mcp.cumplida.com/mcp
```

### ChatGPT

En chatgpt.com/plugins, elija **+** y después **Add custom MCP server**; introduzca `https://mcp.cumplida.com/mcp`,
elija **No authentication**, confirme el aviso y elija **Create as a plugin** (los permisos del espacio de trabajo
pueden restringir esta opción).

### Cursor

`~/.cursor/mcp.json` o `.cursor/mcp.json`:

```json
{ "mcpServers": { "cumplida-biblioteca": { "url": "https://mcp.cumplida.com/mcp" } } }
```

Instalación con un clic:
[Agregar a Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=cumplida-biblioteca&config=eyJ1cmwiOiJodHRwczovL21jcC5jdW1wbGlkYS5jb20vbWNwIn0=)

### VS Code (GitHub Copilot)

`.vscode/mcp.json`:

```json
{ "servers": { "cumplida-biblioteca": { "type": "http", "url": "https://mcp.cumplida.com/mcp" } } }
```

### Windsurf

`~/.codeium/windsurf/mcp_config.json`:

```json
{ "mcpServers": { "cumplida-biblioteca": { "serverUrl": "https://mcp.cumplida.com/mcp" } } }
```

### Cline

`cline_mcp_settings.json` (sin `"type"`, Cline usa SSE; hay que indicarlo):

```json
{ "mcpServers": { "cumplida-biblioteca": { "type": "streamableHttp", "url": "https://mcp.cumplida.com/mcp", "disabled": false, "autoApprove": [] } } }
```

Instrucciones paso a paso para instalarlo de forma automática: [`llms-install.md`](llms-install.md).

### Cualquier cliente, con `curl`

Se le habla con **POST** (un GET a esa dirección responde 405). No hace falta `initialize` para llamar una
herramienta:

```bash
curl -sS https://mcp.cumplida.com/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"leer_disposicion","arguments":{"referencia":"CFF 69-B"}}}'
```

Con `Accept: application/json, text/event-stream` la respuesta llega como evento SSE (el resultado JSON-RPC va en la
línea `data:`); con `Accept: application/json`, como JSON. Envíe un `User-Agent` propio. Más peticiones listas para
copiar: [`examples/curl.sh`](examples/curl.sh).

Archivos de configuración de este repositorio: [`mcp.json`](mcp.json) (Agent Plugins / ChatGPT),
[`.cursor-plugin/plugin.json`](.cursor-plugin/plugin.json) (Cursor), [`server.json`](server.json) (registro oficial).

## Herramientas

Nueve herramientas, todas de sólo lectura (`readOnlyHint: true`, `destructiveHint: false`, `idempotentHint: true`,
`openWorldHint: false`). Las fechas van en `AAAA-MM-DD`; los periodos, en `AAAA-MM` o `AAAA`. La búsqueda es por texto
y en español, con los términos legales mexicanos.

Los ejemplos son respuestas reales del conector (versión 1.6.1, consultadas el 2026-11-19 y cotejadas otra vez el
2026-11-20), recortadas; la respuesta completa de cada uno está en [`examples/respuestas/`](examples/respuestas/).

### `normativa_vigente` — Ley vigente al día del hecho

Busca la ley fiscal vigente en una fecha, por tema o por referencia; sólo versiones aprobadas, con su publicación en el
DOF. Cada resultado trae un tramo, su `version_id` y su fuente oficial.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `consulta` (obligatorio) | texto, 3–500 | El tema en palabras o la referencia («CFF 42», «art. 27 LISR», «regla 3.13.4»). |
| `fecha` | `AAAA-MM-DD` | Un día exacto; manda sobre el periodo. |
| `periodo` | `AAAA-MM` o `AAAA` | El periodo del hecho; se toma su último día. |
| `limite` | 1–10 | Cuántos resultados (8 por omisión). |

> «¿Cuál es el plazo para concluir una visita domiciliaria?» → `{"consulta":"plazo para concluir una visita domiciliaria","limite":2}`

```json
{
  "clave": "CFF:46-A",
  "vigente_desde": "2022-01-01",
  "texto": "Artículo 46-A. Las autoridades fiscales deberán concluir la visita que se desarrolle en el domicilio fiscal de los contribuyentes […] dentro de un plazo máximo de doce meses contado a partir de que se notifique a los contribuyentes el inicio de las facultades de comprobación […]",
  "sigue_con": "leer_disposicion con su version_id"
}
```

### `leer_disposicion` — Leer completa una disposición

Lee completa la versión aprobada que regía el día del hecho, por su referencia o su `version_id`, con su vigencia, el
decreto del DOF que le dio ese texto y la compilación de donde se tomó.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `referencia` | texto, 2–120 | «CFF 69-B», «art. 27 LISR», «regla 2.7.1.21». La `clave` de un resultado (`CFF:69-B`) no es una referencia: escriba «CFF 69-B» o use el `version_id`. |
| `version_id` | texto | El `version_id` que dio otra herramienta: lee esa versión exacta. |
| `fecha` / `periodo` | fecha / periodo | Eligen la versión; sin ellas, la de hoy. |
| `desde` | entero | Desde qué carácter seguir, cuando la respuesta dijo `sigue_desde`. |

> «Léeme el artículo 69-B del CFF vigente al 30 de junio de 2026» → `{"referencia":"CFF 69-B","fecha":"2026-06-30"}`

```json
{
  "clave": "CFF:69-B",
  "vigente_desde": "2022-01-01",
  "decreto": { "fecha_dof": "2021-11-12", "url": "https://www.dof.gob.mx/nota_detalle.php?codigo=5635286&fecha=12/11/2021" },
  "como_citar": "Artículo 69-B del Código Fiscal de la Federación, en su texto vigente desde el 1 de enero de 2022 (publicado el 12 de noviembre de 2021 en el Diario Oficial de la Federación) […]",
  "texto": "Artículo 69-B. Cuando la autoridad fiscal detecte que un contribuyente ha estado emitiendo comprobantes sin contar con los activos, personal, infraestructura o capacidad material […]"
}
```

### `que_cambio_en_la_norma` — Qué cambió en la norma

Compara la versión que regía en `fecha` (sin ella, la más reciente) contra la anterior: el párrafo casi igual, marcado
por palabra; el que salió o entró, entero. Lista todas las versiones con su `version_id`.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `referencia` (obligatorio) | texto, 2–120 | «CFF 42», «art. 27 LISR», «regla 2.7.1.21». |
| `fecha` / `periodo` | fecha / periodo | Un día o periodo dentro de la vigencia de la versión que se compara. |

> «¿Qué cambió en el artículo 42 del CFF?» → `{"referencia":"CFF 42"}`

```json
{
  "antes":   { "vigenteDesde": "2022-01-01", "vigenteHasta": "2025-12-31" },
  "despues": { "vigenteDesde": "2026-01-01", "dof": { "fecha": "2025-11-07" } },
  "cambios": [
    { "tipo": "cambio", "marcado": "… deberá realizarse conforme al procedimiento [-previsto-]{+establecido+} en el artículo 49 de este [-Código-]{+Código, con excepción de […]" },
    { "tipo": "entro", "texto": "g)\tQue los comprobantes fiscales amparen operaciones existentes, verdaderas o actos jurídicos reales […]" }
  ],
  "parrafos": { "salieron": 3, "entraron": 6, "cambiaron": 2 },
  "total_de_versiones": 9
}
```

### `que_publico_el_dof` — Qué publicó el DOF y qué cambió

Lista las publicaciones del DOF y cada disposición que cambiaron, por nota del DOF, día, ordenamiento o palabras.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `consulta` | texto, 3–200 | «reforma fiscal 2027», «Ley de Ingresos 2027», «LISR 2027». |
| `codigo_dof` | 5–9 dígitos | La nota del DOF («5803757»). |
| `fecha` / `hasta` | fecha | Día de publicación; con `hasta`, un rango. |
| `ordenamiento` | clave | «LISR», «LIVA», «LIF», «CFF», «LFD», «RMF». |
| `pagina` | entero | Página de resultados. |

> «¿Qué publicó el DOF en la reforma fiscal 2027?» → `{"consulta":"reforma fiscal 2027"}`

```json
{
  "paquete": { "anio": 2027, "leyes": ["LIF", "LISR", "…"] },
  "total_de_publicaciones": 3,
  "publicaciones": [
    {
      "codigo_dof": "5803757",
      "titulo": "Decreto por el que se expide la Ley de Ingresos de la Federación para el Ejercicio Fiscal de 2027.",
      "fecha_dof": "2026-11-13",
      "rige_desde": "2027-01-01",
      "con_texto_aprobado": 56
    }
  ]
}
```

### `buscar_jurisprudencia` — Buscar precedentes

Busca precedentes vigentes por tema, lo obligatorio primero, con su cita formal.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `consulta` (obligatorio) | texto, 3–500 | El tema en 3 a 6 palabras, en español; no un número de tesis. |
| `solo_obligatoria` | booleano | Sólo jurisprudencia y precedentes obligatorios. |
| `fuentes` | lista | `SJF`, `SCJN_SENTENCIAS`, `TFJA_SCTJ`, `PRODECON`. |
| `tipos` | lista | `JURISPRUDENCIA`, `TESIS_AISLADA`, `PRECEDENTE`, `CRITERIO_AISLADO`, `SENTENCIA`, `CRITERIO_PRODECON`, `ACUERDO_CONCLUSIVO`. |
| `publicada_hasta` / `fecha_del_hecho` | fecha | Corte de publicación; texto que interpretó frente al del día del hecho. |
| `limite` | 1–10 | Cuántos resultados. |

> «¿Qué jurisprudencia obligatoria dice que la orden de visita debe precisar su objeto?» → `{"consulta":"la orden de visita debe precisar su objeto","solo_obligatoria":true,"limite":2}`

```json
{
  "numero": "2a./J. 7/2002",
  "rubro": "VISITA DOMICILIARIA PARA VERIFICAR EL CUMPLIMIENTO DE OBLIGACIONES FISCALES. AL PRECISAR EL PERIODO QUE DEBE SER REVISADO, LA ORDEN RESPECTIVA DEBE ESTABLECER C[…]",
  "organo": "Segunda Sala",
  "vigencia_del_criterio": "VIGENTE",
  "obligatoriedad": "OBLIGATORIA",
  "obliga_a": "a todos los órganos jurisdiccionales salvo el Pleno y la otra Sala de la SCJN (Ley de Amparo, art. 217)",
  "fuente_oficial": "https://sjf2.scjn.gob.mx/detalle/tesis/187649"
}
```

### `leer_precedente` — Leer un precedente

Lee completo un precedente por su número, registro o clave, con su vigencia, a quién obliga, su cita formal, su fuente
oficial, lo que dice de otros criterios y lo que otros dicen de él.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `referencia` (obligatorio) | texto, 3–120 | «2a./J. 22/98», «registro 2031002» o «SJF:2031002». |
| `desde` | entero | Desde qué carácter seguir el texto. |

> «Léeme la jurisprudencia 2a./J. 93/2019 (10a.)» → `{"referencia":"2a./J. 93/2019 (10a.)"}`

```json
{
  "numero": "2a./J. 93/2019 (10a.)",
  "rubro": "PRESUNCIÓN DE INEXISTENCIA DE OPERACIONES. PLAZO PARA DECIDIR EN DEFINITIVA SOBRE LA SITUACIÓN JURÍDICA DE LOS CONTRIBUYENTES QUE SE UBICAN EN EL SUPUESTO DEL PRIMER PÁRRAFO DEL ARTÍCULO 69-B DEL CÓDIGO FISCAL DE LA FEDERACIÓN (SISTEMA NORMATIVO VIGENTE EN 2016 Y 2017).",
  "organo": "Segunda Sala",
  "vigencia_del_criterio": "VIGENTE",
  "obligatoriedad": "OBLIGATORIA",
  "publicada": "2019-07-05",
  "fuente_oficial": "https://sjf2.scjn.gob.mx/detalle/tesis/2020265"
}
```

### `precedentes_de_un_articulo` — Precedentes de un artículo

Los precedentes que aplican o interpretan un artículo, sólo lo que sirve de apoyo: lo obligatorio primero y, dentro, la
SCJN antes que los Plenos, los Colegiados y el TFJA. Cada uno dice si su relación con el artículo está confirmada y,
si se puede saber, el texto que interpretó frente al que rige el día del hecho.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `articulo` (obligatorio) | texto, 3–80 | «CFF 69-B», «art. 51 de la LFPCA». |
| `tema` | texto | Ordena primero los que tratan el tema (no filtra). |
| `fraccion` | romano | Deja fuera lo que habla de otra fracción. |
| `fecha_del_hecho` | fecha | Compara el texto interpretado con el que rige ese día. |
| `limite` / `desde` | entero | Paginación (10 por página, hasta 30). |

> «¿Qué precedentes interpretan el plazo para desvirtuar del artículo 69-B del CFF?» → `{"articulo":"CFF 69-B","tema":"plazo para desvirtuar","limite":2}`

```json
{
  "numero": "2a./J. 23/2020 (10a.)",
  "estado_de_la_relacion": "confirmada",
  "texto_que_interpreto": {
    "comparacion": "CAMBIO",
    "frase": "Interpretó el texto del CFF 69-B del 2014-01-01 al 2018-07-24 (tomado de lo que dice su rubro, el texto vigente al 2018-06-24); el texto que rige el 2026-11-19 […]"
  }
}
```

### `vigencia_de_un_criterio` — ¿Sigue vigente este criterio?

Dice si un criterio está VIGENTE, AISLADA, SOBRESALIENTE, SUPERADA, INTERRUMPIDA o SUSPENDIDA, si sirve de apoyo y cuál
lo superó, con su pasaje. Con `sabido_al`, qué vigencia tenía según lo que la biblioteca sabía ese día.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `referencia` (obligatorio) | texto, 3–120 | Número, registro o clave. |
| `sabido_al` | fecha | Vigencia según lo sabido ese día y cada cambio desde entonces. |

> «¿Sigue vigente la 2a./J. 93/2019 (10a.)?» → `{"referencia":"2a./J. 93/2019 (10a.)"}`

```json
{ "numero": "2a./J. 93/2019 (10a.)", "vigencia_del_criterio": "VIGENTE", "sirve_de_apoyo": true, "total_en_contra": 0 }
```

### `verificar_citas` — Verificar las citas de un texto

Coteja cada cita de un texto contra la biblioteca: si existe, si la transcripción es literal, si la versión de la ley
regía el día del hecho, si sirve de apoyo y a quién obliga. Cada cita sale en verde, ámbar o rojo, con su porqué y la
cita formal corregida. Hasta 40 citas por llamada. El texto no se guarda completo.

| Parámetro | Tipo | Descripción |
| --- | --- | --- |
| `texto` (obligatorio) | texto, hasta 20,000 | Lo que se transcribe de la ley o de una tesis, entre comillas, para cotejarlo literal. |
| `fecha_del_hecho` | fecha | Decide qué versión de la ley regía. |

> «Conforme al artículo 46-A del Código Fiscal de la Federación, "Las autoridades fiscales deberán concluir la visita
> […] dentro de un plazo máximo de doce meses contado a partir de que se notifique a los contribuyentes el inicio de las
> facultades de comprobación".» → `{"texto":"…","fecha_del_hecho":"2026-06-30"}`

```json
{
  "citas": [
    {
      "cita": "46-A del Código Fiscal de la Federación",
      "color": "verde",
      "motivo": "CORRECTA",
      "porque": "Existe, la transcripción es literal y la oración no le atribuye nada más.",
      "fuente": { "clase": "LEY", "clave": "CFF:46-A", "url": "https://cumplida.com/biblioteca/ley/cff/46-A?fecha=2026-06-30" }
    }
  ],
  "cuenta": { "verde": 1, "ambar": 0, "rojo": 0 },
  "precedentes_que_no_cita": [ { "numero": "IX-J-1aS-32", "articulo": "CFF:46-A" }, "[…]" ]
}
```

La misma transcripción con una palabra cambiada («contados» por «contado») sale en **rojo**, `TRANSCRIPCION_ALTERADA`:
«escribe «contados» donde dice «contado»». Lo que el texto deduce de la cita sin transcribirlo sale en **ámbar**
(«revíselo usted»): esta edición no juzga paráfrasis.

## Prompts y recurso

| Tipo | Nombre | Qué hace |
| --- | --- | --- |
| Prompt | `consulta_fiscal` (`pregunta`, `fecha` opcional) | Responde una consulta con la ley vigente a la fecha del hecho y los precedentes que apliquen, citados y verificados. |
| Prompt | `verificar_un_texto` (`texto`) | Coteja cada artículo y cada tesis que cita un texto antes de entregarlo. |
| Recurso | `cumplida://biblioteca/como-empezar` | El orden de las llamadas y los argumentos que funcionan para cada herramienta. |

Recorrido recomendado: `normativa_vigente` (o `leer_disposicion` si ya se sabe el artículo) → `leer_disposicion` con el
`version_id` → `buscar_jurisprudencia` o `precedentes_de_un_articulo` → `leer_precedente` y `vigencia_de_un_criterio`
antes de citar → `verificar_citas` sobre el borrador.

## Cómo es cada resultado

Cada resultado trae:

| Campo | Contenido |
| --- | --- |
| `como_citar` | La cita formal. |
| `fuente_oficial` | La publicación oficial (DOF, Semanario Judicial de la Federación, TFJA, PRODECON). |
| `vigencia` | Desde cuándo rige el texto y qué decreto se lo dio, o la vigencia del criterio. |
| `url` | La página en cumplida.com, cuando el sitio la publica; si no, `null`. |
| `atribucion` | «Fuente: Biblioteca fiscal de Cumplida, edición abierta · cumplida.com». |
| `aviso_legal` | «Información de consulta; no constituye asesoría fiscal ni legal.» |
| `consultado_el` | Fecha y hora de la consulta. |

Los resultados son neutros: no llevan texto promocional ni instrucciones al modelo. El contenido legal está en
español; las instrucciones, las herramientas y los errores también se sirven en inglés. Una consulta escrita en otro
idioma no se busca: la respuesta dice cómo repetirla en español.

## Límites de uso

- **20 llamadas por minuto y 400 al día por conexión.** Devuelva el `Mcp-Session-Id` que entrega el servidor.
- Ante un 429 o «ocupado», espere lo que indique `Retry-After`. Cada error dice qué cambiar en la petición.
- Un texto largo llega cortado y dice con qué `desde` seguir.
- `OPTIONS /mcp` responde con CORS (`Access-Control-Allow-Origin: *`).

## Edición abierta y conector del despacho

| | Edición abierta (este conector) | Conector del despacho |
| --- | --- | --- |
| Dirección | `https://mcp.cumplida.com/mcp` | `https://app.cumplida.com/api/mcp` |
| Acceso | Sin registro | OAuth, con la cuenta, el rol y la cartera de cada persona |
| Ley vigente a la fecha del hecho, DOF, precedentes y verificación de citas | Sí | Sí |
| Datos de la cartera conciliados contra el SAT, cifras calculadas y casos de defensa | No | Sí |
| Criterios de auditoría del SAT frente a cada contribuyente, materialidad, simulacro y estrategia | No | Sí |
| Costo | Gratuita, con límite de uso | $490 al mes por persona conectada, más IVA; el plan Completo incluye una ([precios](https://cumplida.com/precios)) |
| Cómo empezar | Agregar la dirección | «Audite un contribuyente sin costo» en [cumplida.com](https://cumplida.com): un contribuyente sin costo, sin límite de tiempo; después, 14 días para toda la cartera, sin tarjeta |

Lo que agrega el conector del despacho, con detalle: [Cumplida/conector-del-despacho](https://github.com/Cumplida/conector-del-despacho).

## Cómo citar

Los términos de uso piden citar a Cumplida como fuente. Cada resultado trae su `como_citar` (la cita de la disposición
o del precedente) y su `atribucion`. Para citar la biblioteca:

> Cumplida. *Biblioteca fiscal de Cumplida · edición abierta* [servidor MCP]. https://mcp.cumplida.com/mcp. Consultado el AAAA-MM-DD.

Formato para gestores de referencias: [`CITATION.cff`](CITATION.cff).

## Términos, privacidad y soporte

| Para qué | Dirección |
| --- | --- |
| Términos de uso de la edición abierta | https://cumplida.com/legal/biblioteca-abierta |
| Aviso de privacidad | https://cumplida.com/legal/privacy-policy |
| Términos del servicio | https://cumplida.com/legal/terms |
| Soporte (alcance, límites y cómo reportar un error en un texto legal) | https://cumplida.com/soporte · soporte@cumplida.com |
| Seguridad | [SECURITY.md](SECURITY.md) · https://cumplida.com/security |
| Documentación en el sitio | https://cumplida.com/agentes · https://cumplida.com/conectores |
| Registro oficial de MCP | `com.cumplida/biblioteca` |

Las consultas se registran para mejorar la biblioteca: antes de guardarse se sustituyen los datos que identifican a una
persona (RFC, CURP, nombres, correos, teléfonos, folios fiscales); no se guardan la dirección IP ni el agente de
usuario, y el registro se borra a los 90 días. No escriba datos de sus clientes en una consulta.

Para reportar un texto legal con un error, abra un *issue* con la plantilla «Error en un texto legal» o escriba a
soporte@cumplida.com.

## Licencia

La documentación y los ejemplos de este repositorio se publican con la licencia
[Creative Commons Atribución 4.0 Internacional](LICENSE) (CC BY 4.0): pueden copiarse y adaptarse citando a Cumplida.
Los fragmentos de código de `examples/` también se ofrecen con la licencia MIT ([`examples/LICENSE`](examples/LICENSE)).
El uso del servicio se rige por sus [términos](https://cumplida.com/legal/biblioteca-abierta).

---

Cumplida · Zapopan, Jalisco, México · [cumplida.com](https://cumplida.com) · hola@cumplida.com
