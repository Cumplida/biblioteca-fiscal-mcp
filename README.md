<!-- cumplida:cabecera -->
<p align="center">
  <a href="https://cumplida.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset=".github/marca/logo-oscuro.svg">
      <img src=".github/marca/logo-claro.svg" alt="Cumplida" width="176">
    </picture>
  </a>
</p>

<h1 align="center">Biblioteca fiscal de Cumplida · edición abierta</h1>

<p align="center">Ley fiscal y jurisprudencia de México por MCP, vigentes a una fecha y listas para citar. Sin cuenta, sólo lectura.</p>

<p align="center">
  <a href="https://github.com/Cumplida/biblioteca-fiscal-mcp/blob/main/LICENSE"><img alt="Licencia" src="https://img.shields.io/badge/licencia-MIT-1a2b4a?style=flat-square&labelColor=67645c"></a>
  <a href="https://github.com/Cumplida/biblioteca-fiscal-mcp/blob/main/CHANGELOG.md"><img alt="Versión" src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FCumplida%2Fbiblioteca-fiscal-mcp%2Fmain%2Fserver.json&query=%24.version&label=versi%C3%B3n&style=flat-square&labelColor=67645c&color=1a2b4a"></a>
  <a href="https://modelcontextprotocol.io"><img alt="MCP" src="https://img.shields.io/badge/MCP-Streamable%20HTTP-1a2b4a?style=flat-square&labelColor=67645c"></a>
</p>

<p align="center">
  <a href="#conectarlo">Conectarlo</a> ·
  <a href="#herramientas">Herramientas</a> ·
  <a href="#límites-de-uso">Límites de uso</a> ·
  <a href="https://cumplida.com/biblioteca">La biblioteca en cumplida.com</a>
</p>
<!-- /cumplida:cabecera -->

## Para qué sirve y para quién

Ley fiscal mexicana y jurisprudencia, con la versión que regía en la fecha que usted indique, por MCP. Sólo lectura,
sin cuenta ni llave, con límite de uso. Para el contador, el fiscalista o el abogado que consulta la ley desde su
asistente de inteligencia artificial, y para quien construye un agente que debe citar la ley vigente a una fecha.

```
https://mcp.cumplida.com/mcp
```

Es un servidor MCP remoto (Streamable HTTP) de Cumplida. Responde con:

- **La ley fiscal mexicana por versión:** leyes federales, reglamentos, la Resolución Miscelánea Fiscal y sus anexos,
  las Reglas Generales de Comercio Exterior, seguridad social, antilavado, estímulos y tratados. Cada disposición trae
  su vigencia y el decreto del Diario Oficial de la Federación (DOF) que le dio ese texto. Si usted indica la fecha del
  hecho, recibe el texto que regía ese día.
- **Lo que publicó el DOF** y lo que cambió en cada disposición.
- **Precedentes** de la Suprema Corte, los Plenos, los Tribunales Colegiados, el Tribunal Federal de Justicia
  Administrativa (TFJA) y PRODECON, con su vigencia, a quién obligan y su cita formal.
- **La verificación de las citas** de un texto antes de entregarlo.

Este repositorio documenta el servicio y trae ejemplos. El código del servidor no se publica.

## Uso en cinco líneas

```bash
claude mcp add --transport http cumplida-biblioteca https://mcp.cumplida.com/mcp
```

Después, en la conversación: «Léame el artículo 69-B del CFF vigente al 30 de junio de 2026 y deme su cita formal.»
En Claude, ChatGPT, Cursor y cualquier otro cliente MCP, vea [Conectarlo](#conectarlo).

## Consulta en línea

La misma biblioteca, en el navegador y sin conector: [cumplida.com/biblioteca](https://cumplida.com/biblioteca).

## Contenido

- [Qué contiene](#qué-contiene)
- [Conectarlo](#conectarlo)
- [Herramientas](#herramientas)
- [Preguntas de ejemplo](#preguntas-de-ejemplo)
- [Límites de uso](#límites-de-uso)
- [Qué no es](#qué-no-es)
- [Enlaces](#enlaces)
- [Cómo citar](#cómo-citar)
- [Summary in English](#summary-in-english)

## Qué contiene

Corte al 1 de diciembre de 2026. La biblioteca reúne 231 ordenamientos con 43,290 disposiciones y 64,129 versiones aprobadas, y 1,985,087 documentos de jurisprudencia: 362,149 tesis, jurisprudencias, precedentes y criterios, y 1,622,938 sentencias. Sólo se cuenta lo aprobado, que es lo que entrega el conector.

| Fuente | Documentos | Desde | Última publicación o incorporación |
| --- | ---: | --- | --- |
| Constitución Política de los Estados Unidos Mexicanos | 1 ordenamiento · 304 versiones | 1 de mayo de 1917 | 7 de octubre de 2026 |
| Leyes fiscales federales | 13 ordenamientos · 3,544 versiones | 1 de enero de 1980 | 13 de noviembre de 2026 |
| Reglamentos fiscales federales | 6 ordenamientos · 740 versiones | 5 de diciembre de 2006 | 21 de diciembre de 2021 |
| Resolución Miscelánea Fiscal, sus anexos y la Resolución de Facilidades Administrativas | 10 ordenamientos · 18,425 versiones | 1 de enero de 2016 | 30 de octubre de 2026 |
| Criterios del SAT | 2 ordenamientos · 690 versiones | 6 de enero de 2024 | 17 de julio de 2026 |
| Comercio exterior y aduanas | 14 ordenamientos · 4,107 versiones | 28 de julio de 1993 | 28 de octubre de 2026 |
| Seguridad social | 15 ordenamientos · 1,662 versiones | 24 de abril de 1972 | 15 de enero de 2026 |
| Prevención de lavado de dinero (antilavado) | 3 ordenamientos · 460 versiones | 17 de julio de 2013 | 7 de agosto de 2026 |
| Estímulos, decretos y valores de referencia | 8 ordenamientos · 100 versiones | 1 de enero de 2014 | 9 de enero de 2026 |
| Defensa y procedimiento | 12 ordenamientos · 4,573 versiones | 17 de septiembre de 1931 | 13 de noviembre de 2026 |
| Tratados para evitar la doble tributación e intercambio de información | 63 ordenamientos · 2,277 versiones | 23 de enero de 1990 | 4 de agosto de 2023 |
| Tratados comerciales | 4 ordenamientos · 559 versiones | 1 de julio de 2000 | 29 de junio de 2020 |
| Leyes fiscales de los estados | 56 ordenamientos · 13,138 versiones | 1 de junio de 2020 | 20 de noviembre de 2026 |
| Normas fiscales de Estados Unidos | 3 ordenamientos · 148 versiones | 13 de noviembre de 1966 | 23 de octubre de 2026 |
| Legislación mercantil, financiera, laboral, civil y otras leyes federales | 21 ordenamientos · 13,402 versiones | 1 de enero de 1890 | 10 de julio de 2026 |
| Semanario Judicial de la Federación: tesis y jurisprudencias | 312,274 | 1 de enero de 1911 | 27 de noviembre de 2026 |
| Sentencias de la Suprema Corte de Justicia de la Nación | 106,716 | 5 de junio de 1989 | 1 de diciembre de 2026 |
| Sentencias de Tribunales Colegiados y Juzgados de Distrito (versiones públicas) | 648,325 | 1 de enero de 2018 | 1 de diciembre de 2026 |
| TFJA: jurisprudencias, precedentes y criterios aislados | 48,334 | 1 de enero de 1937 | 23 de noviembre de 2026 |
| TFJA: sentencias (versiones públicas) | 867,897 | 3 de enero de 2000 | 1 de diciembre de 2026 |
| PRODECON: criterios y acuerdos conclusivos | 1,541 | 21 de octubre de 2011 | 28 de octubre de 2026 |

El detalle por fuente (disposiciones, tipos de documento, instancias y de dónde se obtiene cada una) está en
[`FUENTES.md`](FUENTES.md) y en [`fuentes.json`](fuentes.json); al día, en
[cumplida.com/biblioteca/fuentes](https://cumplida.com/biblioteca/fuentes) y con la herramienta
`fuentes_y_cobertura` del conector.

## Conectarlo

No pide cuenta, contraseña ni llave. Nombre sugerido: `cumplida-biblioteca`.

### Claude (claude.ai y la aplicación de escritorio)

1. **Customize › Connectors**, después **+ Add › Add custom connector**.
2. Nombre: `Biblioteca fiscal de Cumplida`. URL: `https://mcp.cumplida.com/mcp`. **Continue**.
3. En la autenticación, la opción sin inicio de sesión (*No sign in*). **Add**.

En Team y Enterprise lo agrega quien administra la organización, en **Organization settings › Connectors**; después
cada persona lo conecta. En el plan gratuito cabe un conector personalizado. Guía oficial:
[Get started with custom connectors using remote MCP](https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp).

### Claude Code

```bash
claude mcp add --transport http cumplida-biblioteca https://mcp.cumplida.com/mcp
```

Con `--scope user` queda para todos sus proyectos; con `--scope project` se escribe en el `.mcp.json` del proyecto:

```json
{
  "mcpServers": {
    "cumplida-biblioteca": {
      "type": "http",
      "url": "https://mcp.cumplida.com/mcp"
    }
  }
}
```

Guía oficial: [Connect Claude Code to tools via MCP](https://code.claude.com/docs/en/mcp).

### ChatGPT

1. Abra **Plugins**, elija **+** y después **Add custom MCP server**.
2. Escriba un nombre y, en **Connection**, la URL `https://mcp.cumplida.com/mcp`.
3. En la autenticación, ninguna: el servidor no la pide.
4. Lea el aviso de riesgo, marque la casilla y elija **Create as a plugin**.

Para usarlo, escriba `@` en la conversación y elija el plugin. Según la guía de OpenAI, sólo funciona en la web; en
Pro se admiten servidores con permisos de lectura (todas las herramientas de éste son de sólo lectura), y en Business,
Enterprise y Edu lo crean quienes administran el espacio. Guía oficial:
[Developer mode, apps and full MCP connectors in ChatGPT](https://help.openai.com/en/articles/12584461-developer-mode-apps-and-full-mcp-connectors-in-chatgpt-beta).

### Cursor

En `~/.cursor/mcp.json` (todos los proyectos) o `.cursor/mcp.json` (un proyecto):

```json
{
  "mcpServers": {
    "cumplida-biblioteca": {
      "url": "https://mcp.cumplida.com/mcp"
    }
  }
}
```

Guía oficial: [MCP en Cursor](https://cursor.com/docs/context/mcp).

### Cualquier cliente MCP

Use la URL `https://mcp.cumplida.com/mcp` con el transporte Streamable HTTP y sin autenticación. La forma de
configurarlo cambia en cada cliente; consulte su documentación.

### Con `curl`

Se le habla con **POST** (un GET responde 405):

```bash
curl -sS https://mcp.cumplida.com/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"leer_disposicion","arguments":{"referencia":"CFF 69-B"}}}'
```

Con `Accept: application/json` la respuesta llega como JSON; con `Accept: application/json, text/event-stream`, como
un evento SSE (el resultado va en la línea `data:`). Scripts completos, con `curl` y con Python sin dependencias:
[`ejemplos/`](ejemplos/).

## Herramientas

Diez herramientas, todas de sólo lectura (`readOnlyHint: true`, `destructiveHint: false`, `idempotentHint: true`).
Las fechas van en `AAAA-MM-DD` y los periodos en `AAAA-MM`. La búsqueda es por texto y en español, con los términos
legales mexicanos.

| Herramienta | Qué hace | Argumentos (* obligatorio) |
| --- | --- | --- |
| `normativa_vigente` | Busca la ley vigente en una fecha, por tema o por referencia. | `consulta`*, `fecha`, `periodo`, `limite` |
| `leer_disposicion` | Lee completa la versión aprobada que regía el día del hecho, con su decreto del DOF. | `referencia` o `version_id`, `fecha`, `periodo`, `desde` |
| `que_cambio_en_la_norma` | Compara una versión de una disposición con la anterior: qué salió, qué entró y qué cambió. | `referencia`*, `fecha`, `periodo` |
| `que_publico_el_dof` | Qué publicó el DOF y qué disposiciones cambió cada decreto. | `consulta`, `codigo_dof`, `fecha`, `hasta`, `ordenamiento`, `pagina` |
| `buscar_jurisprudencia` | Busca precedentes vigentes por tema, lo obligatorio primero. | `consulta`*, `solo_obligatoria`, `fuentes`, `tipos`, `publicada_hasta`, `fecha_del_hecho`, `limite` |
| `leer_precedente` | Lee un precedente completo: vigencia, a quién obliga, cita formal y relaciones con otros criterios. | `referencia`*, `desde` |
| `precedentes_de_un_articulo` | Los precedentes que aplican o interpretan un artículo, lo obligatorio primero. | `articulo`*, `tema`, `fraccion`, `fecha_del_hecho`, `limite`, `desde` |
| `vigencia_de_un_criterio` | Si un criterio sigue vigente, si sirve de apoyo y cuál lo superó. | `referencia`*, `sabido_al` |
| `verificar_citas` | Coteja cada cita de un texto contra la biblioteca y la marca en verde, ámbar o rojo. | `texto`*, `fecha_del_hecho` |
| `fuentes_y_cobertura` | Qué fuentes cubre la biblioteca y cuántos documentos tiene cada una, desde qué fecha, su última actualización y la fuente oficial. | ninguno |

Además, dos prompts (`consulta_fiscal` y `verificar_un_texto`) y dos recursos: `cumplida://biblioteca/como-empezar`,
con el orden de las llamadas, y `cumplida://biblioteca/fuentes-y-cobertura`, con el inventario por fuente.

Cada resultado trae `como_citar` (la cita formal), `fuente_oficial` (DOF, Semanario Judicial de la Federación, TFJA o
PRODECON), su vigencia, `url` (la página en cumplida.com, o `null` si el sitio no la publica), `atribucion`,
`aviso_legal` y `consultado_el`.

### Ejemplos de llamada y respuesta

Respuestas reales del 2026-12-01 (versión 1.6.1), recortadas. La respuesta de cada herramienta, más completa, está en
[`ejemplos/respuestas/`](ejemplos/respuestas/).

**`normativa_vigente`** · `{"consulta":"plazo para concluir una visita domiciliaria","limite":2}`

```json
{
  "fecha": "2026-12-01",
  "fecha_elegida_por": "hoy",
  "disposiciones": [{
    "clave": "CFF:46-A",
    "vigente_desde": "2022-01-01",
    "texto": "Artículo 46-A. Las autoridades fiscales deberán concluir la visita que se desarrolle en el domicilio fiscal de los contribuyentes […]",
    "sigue_con": "leer_disposicion con su version_id",
    "url": "https://cumplida.com/biblioteca/ley/cff/46-A?fecha=2026-12-01"
  }]
}
```

**`leer_disposicion`** · `{"referencia":"CFF 69-B","fecha":"2026-06-30"}`

```json
{
  "clave": "CFF:69-B",
  "vigente_desde": "2022-01-01",
  "decreto": { "fecha_dof": "2021-11-12", "url": "https://www.dof.gob.mx/nota_detalle.php?codigo=5635286&fecha=12/11/2021" },
  "como_citar": "Artículo 69-B del Código Fiscal de la Federación, en su texto vigente desde el 1 de enero de 2022 (publicado el 12 de noviembre de 2021 en el Diario Oficial de la Federación).",
  "texto": "Artículo 69-B. Cuando la autoridad fiscal detecte que un contribuyente ha estado emitiendo comprobantes sin contar con los activos, personal, infraestructura o capacidad material […]"
}
```

**`que_cambio_en_la_norma`** · `{"referencia":"CFF 42"}`

```json
{
  "antes": { "vigenteDesde": "2022-01-01", "vigenteHasta": "2025-12-31" },
  "despues": { "vigenteDesde": "2026-01-01", "dof": { "fecha": "2025-11-07" } },
  "cambios": [{ "tipo": "cambio", "marcado": "… deberá realizarse conforme al procedimiento [-previsto-]{+establecido+} en el artículo 49 de este [-Código-]{+Código, con excepción de la obligación establecida en el inciso g),+} […]" }],
  "parrafos": { "salieron": 3, "entraron": 6, "cambiaron": 2 },
  "total_de_versiones": 9
}
```

**`que_publico_el_dof`** · `{"consulta":"reforma fiscal 2027"}`

```json
{
  "paquete": { "anio": 2027 },
  "total_de_publicaciones": 3,
  "publicaciones": [{
    "codigo_dof": "5803757",
    "titulo": "Decreto por el que se expide la Ley de Ingresos de la Federación para el Ejercicio Fiscal de 2027.",
    "fecha_dof": "2026-11-13",
    "rige_desde": "2027-01-01",
    "con_texto_aprobado": 56
  }]
}
```

**`buscar_jurisprudencia`** · `{"consulta":"la orden de visita debe precisar su objeto","solo_obligatoria":true,"limite":2}`

```json
{
  "numero": "2a./J. 59/97",
  "rubro": "ORDEN DE VISITA DOMICILIARIA, SU OBJETO.",
  "organo": "Segunda Sala",
  "vigencia_del_criterio": "VIGENTE",
  "obligatoriedad": "OBLIGATORIA",
  "fuente_oficial": "https://sjf2.scjn.gob.mx/detalle/tesis/197273"
}
```

**`leer_precedente`** · `{"referencia":"2a./J. 93/2019 (10a.)"}`

```json
{
  "numero": "2a./J. 93/2019 (10a.)",
  "rubro": "PRESUNCIÓN DE INEXISTENCIA DE OPERACIONES. PLAZO PARA DECIDIR EN DEFINITIVA SOBRE LA SITUACIÓN JURÍDICA DE LOS CONTRIBUYENTES […]",
  "organo": "Segunda Sala",
  "vigencia_del_criterio": "VIGENTE",
  "publicada": "2019-07-05",
  "obligatoria_desde": "2019-07-08",
  "fuente_oficial": "https://sjf2.scjn.gob.mx/detalle/tesis/2020265"
}
```

**`precedentes_de_un_articulo`** · `{"articulo":"CFF 69-B","tema":"plazo para desvirtuar","limite":2}`

```json
{
  "numero": "2a./J. 23/2020 (10a.)",
  "estado_de_la_relacion": "confirmada",
  "texto_que_interpreto": {
    "comparacion": "CAMBIO",
    "frase": "Interpretó el texto del CFF 69-B del 2014-01-01 al 2018-07-24 […]; el texto que rige el 2026-12-01 (vigente desde el 2022-01-01) es distinto […]"
  }
}
```

**`vigencia_de_un_criterio`** · `{"referencia":"2a./J. 93/2019 (10a.)"}`

```json
{ "numero": "2a./J. 93/2019 (10a.)", "vigencia_del_criterio": "VIGENTE", "sirve_de_apoyo": true, "total_en_contra": 0 }
```

**`verificar_citas`** · `{"texto":"Conforme al artículo 46-A del Código Fiscal de la Federación, \"Las autoridades fiscales deberán concluir la visita […]\".","fecha_del_hecho":"2026-06-30"}`
(la llamada lleva la transcripción completa; está en [`ejemplos/respuestas/verificar_citas.json`](ejemplos/respuestas/verificar_citas.json))

```json
{
  "citas": [{
    "cita": "46-A del Código Fiscal de la Federación",
    "color": "verde",
    "motivo": "CORRECTA",
    "porque": "Existe, la transcripción es literal y la oración no le atribuye nada más."
  }],
  "cuenta": { "verde": 1, "ambar": 0, "rojo": 0 }
}
```

## Preguntas de ejemplo

Con el conector agregado, escríbalas tal cual en la conversación:

1. ¿Cuál es el plazo para concluir una visita domiciliaria según el CFF vigente hoy?
2. Léame completo el artículo 69-B del CFF vigente al 30 de junio de 2026 y deme su cita formal.
3. ¿Qué decía el artículo 27 de la LISR en marzo de 2023?
4. ¿Qué cambió en el artículo 42 del CFF con la última reforma?
5. ¿Qué publicó el DOF en la reforma fiscal 2027 y qué artículos cambió?
6. ¿Qué jurisprudencia obligatoria dice que la orden de visita debe precisar su objeto?
7. ¿Qué precedentes interpretan el plazo para desvirtuar la presunción del artículo 69-B del CFF?
8. ¿Sigue vigente la 2a./J. 93/2019 (10a.)? ¿A quién obliga?
9. ¿Hay criterios de PRODECON sobre la devolución del saldo a favor de IVA?
10. Verifique las citas de este escrito antes de que lo entregue: «…»

Para que una transcripción se coteje palabra por palabra, póngala entre comillas junto a la cita. Indique la fecha del
hecho cuando la pregunta sea de un ejercicio pasado.

## Límites de uso

Los declara el propio servidor en sus instrucciones:

- 20 llamadas por minuto y 400 al día por conexión. Devuelva el `Mcp-Session-Id` que entrega el servidor.
- Ante un 429 o un «ocupado», espere lo que indique `Retry-After`. Cada error dice qué cambiar en la petición.
- Un texto largo llega cortado y dice con qué `desde` seguir.

## Qué no es

- **No es asesoría fiscal ni legal.** Cada resultado lo dice en `aviso_legal`: «Información de consulta; no constituye
  asesoría fiscal ni legal.»
- **No sustituye la fuente.** Cada resultado trae su `fuente_oficial`, el decreto del DOF o la publicación del
  criterio, la vigencia y la fecha de la consulta (`consultado_el`). Cite la disposición con su fecha.
- **No lee datos de ningún despacho ni de ningún contribuyente** y no calcula impuestos. Los datos de una cartera, las
  cifras calculadas y los casos de defensa están en el conector del despacho de Cumplida, con la cuenta de cada persona
  ([cumplida.com/conectores](https://cumplida.com/conectores)).
- **No pide sus datos.** No hay cuenta; según el propio servidor, las consultas se registran sin datos personales. Aun
  así, no escriba datos de sus clientes en una consulta.

## Enlaces

| Para qué | Dirección |
| --- | --- |
| La biblioteca en el sitio | https://cumplida.com/biblioteca |
| Fuentes y cobertura, al día | https://cumplida.com/biblioteca/fuentes |
| Conectores de Cumplida | https://cumplida.com/conectores |
| Para agentes de inteligencia artificial | https://cumplida.com/agentes · https://cumplida.com/llms.txt |
| Términos de la edición abierta | https://cumplida.com/legal/biblioteca-abierta |
| Aviso de privacidad | https://cumplida.com/legal/privacy-policy |
| Soporte y errores en un texto legal | https://cumplida.com/soporte · un *issue* en este repositorio |
| Registro oficial de MCP | `com.cumplida/biblioteca` |

Cambios del servicio: [`CHANGELOG.md`](CHANGELOG.md). Cómo contribuir: [`CONTRIBUTING.md`](CONTRIBUTING.md).
Soporte: [`SUPPORT.md`](SUPPORT.md). Seguridad: [`SECURITY.md`](SECURITY.md).

## Cómo citar

> Cumplida (2026). *Biblioteca fiscal de Cumplida · edición abierta* (versión 1.6.1). Servidor MCP,
> https://mcp.cumplida.com/mcp. https://github.com/Cumplida/biblioteca-fiscal-mcp

Cada disposición o precedente se cita además con su propia cita formal (`como_citar`) y la fecha de consulta. También en
[`CITATION.cff`](CITATION.cff).

## Licencia

La documentación y los ejemplos de este repositorio se publican con la licencia [MIT](LICENSE). Los textos legales y
los precedentes que entrega el servidor no forman parte de este repositorio; su uso se rige por los
[términos de la edición abierta](https://cumplida.com/legal/biblioteca-abierta).

---

## Summary in English

**Cumplida Tax Library — Open Edition** is a free, read-only remote MCP server (Streamable HTTP, no account or key) at
`https://mcp.cumplida.com/mcp`. It serves Mexican tax law by version — federal statutes, regulations, the
Miscellaneous Tax Resolution (RMF) and its annexes, customs rules, social security, anti-money-laundering and treaties —
with the Official Gazette (DOF) decree behind each text, so you get the text in force on the date of the facts. It also
returns precedents from the Supreme Court (SCJN), Plenos, Collegiate Courts, the Federal Administrative Court (TFJA) and
PRODECON with their validity and binding force, and it checks the citations in a draft.

- **Connect:** add `https://mcp.cumplida.com/mcp` as a custom connector in Claude, `claude mcp add --transport http
  cumplida-biblioteca https://mcp.cumplida.com/mcp` in Claude Code, **Plugins › Add custom MCP server** in ChatGPT, or
  `{"mcpServers":{"cumplida-biblioteca":{"url":"https://mcp.cumplida.com/mcp"}}}` in Cursor.
- **Tools (9):** `normativa_vigente`, `leer_disposicion`, `que_cambio_en_la_norma`, `que_publico_el_dof`,
  `buscar_jurisprudencia`, `leer_precedente`, `precedentes_de_un_articulo`, `vigencia_de_un_criterio`,
  `verificar_citas`.
- **Language:** legal content is in Spanish; search with Mexican legal terms in Spanish. The server instructions are
  also available in English with `https://mcp.cumplida.com/mcp?lang=en` or `Accept-Language: en`.
- **Limits:** 20 calls per minute and 400 per day per connection.
- **Not advice:** consultation material only, not tax or legal advice. Every result carries its official source, its
  validity and the consultation date.

<!-- cumplida:pie -->
---

## Sobre Cumplida

Cumplida es software de auditoría y cumplimiento fiscal para despachos contables de México. Con la e.firma de cada cliente descarga del SAT sus CFDI y declaraciones y los concilia todos los días para decirle al despacho qué falta, qué no cuadra y qué riesgo tiene.

[cumplida.com](https://cumplida.com) · [Biblioteca fiscal](https://cumplida.com/biblioteca) · [Todas las herramientas abiertas](https://github.com/Cumplida) · [hola@cumplida.com](mailto:hola@cumplida.com)

### Otras herramientas abiertas de Cumplida

| Repositorio | Qué hace | Para quién |
| --- | --- | --- |
| [rfc-mx](https://github.com/Cumplida/rfc-mx) | Valida RFC y CURP con su dígito verificador y explica por qué no son válidos. JavaScript, Python y línea de comandos. | Contadores y fiscalistas · Quienes programan |
| [dias-habiles-fiscales](https://github.com/Cumplida/dias-habiles-fiscales) | Cuenta plazos fiscales en días hábiles conforme al artículo 12 del CFF, con los días inhábiles del SAT. JavaScript y Python. | Contadores y fiscalistas · Quienes programan |
| [recargos-y-actualizacion](https://github.com/Cumplida/recargos-y-actualizacion) | Calcula la actualización y los recargos de una contribución (CFF 17-A y 21) con el INPC y las tasas oficiales. JavaScript y Python. | Contadores y fiscalistas · Quienes programan |
| [calculadoras-de-nomina-mx](https://github.com/Cumplida/calculadoras-de-nomina-mx) | Calculadoras de nómina en línea y biblioteca de JavaScript y Python: ISR de sueldos con subsidio, aguinaldo, prima vacacional, PTU, finiquito y liquidación, y cuotas del IMSS e INFONAVIT. | Contadores y fiscalistas · Quienes programan |
| [datos-fiscales-mx](https://github.com/Cumplida/datos-fiscales-mx) | Datos fiscales de fuente oficial en JSON, CSV y Excel: tarifas del ISR y del RESICO, UMA, salarios mínimos, INPC, recargos, cuotas del IMSS y el calendario fiscal 2027. | Contadores y fiscalistas · Quienes programan |
| [herramientas-fiscales-mcp](https://github.com/Cumplida/herramientas-fiscales-mcp) | Servidor MCP local para su asistente de inteligencia artificial: valida RFC y CURP, cuenta plazos en días hábiles, calcula recargos, lee CFDI, cruza el 69-B y calcula ISR de sueldos, aguinaldo y finiquito, con su fundamento. | Asistentes de inteligencia artificial |
| [skills-fiscales-mx](https://github.com/Cumplida/skills-fiscales-mx) | Skills para Claude: consulta de ley fiscal con la versión vigente a la fecha del hecho, explicar un CFDI, contar un plazo fiscal y revisar proveedores en el 69-B. | Asistentes de inteligencia artificial |
| [listas-69b-mx](https://github.com/Cumplida/listas-69b-mx) | Las listas de los artículos 69 y 69-B del CFF publicadas por el SAT, normalizadas y con historial. | Contadores y fiscalistas · Quienes programan |
| [cfdi-lector](https://github.com/Cumplida/cfdi-lector) | Lee CFDI 4.0 y 3.3 (ingreso, egreso, traslado, pago y nómina) con sus complementos y los entrega como datos. JavaScript, Python y línea de comandos. | Quienes programan |
| [xml-a-excel](https://github.com/Cumplida/xml-a-excel) | Convierte los XML de sus CFDI, sueltos o en ZIP, a un Excel con comprobantes, conceptos, pagos, nómina y resumen por mes. En su navegador, sin subir nada. | Contadores y fiscalistas |
| [plantillas-fiscales-mx](https://github.com/Cumplida/plantillas-fiscales-mx) | Plantillas de Excel y formatos de Word para contadores: control de cartera, recargos, plazos en días hábiles, IVA mensual, ISR de sueldos y validación de RFC, sin macros y con su fundamento. | Contadores y fiscalistas |

<sub>© 2026 Cumplida · Zapopan, Jalisco, México · Licencia de este repositorio: [MIT](LICENSE) · No constituye asesoría fiscal ni legal.</sub>
<!-- /cumplida:pie -->
