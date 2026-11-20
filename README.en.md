<p align="center">
  <img src="assets/icon-512.png" alt="Cumplida" width="96" height="96">
</p>

<h1 align="center">Cumplida Tax Library — Open Edition (free)</h1>

<p align="center">
  Mexican tax law and case law, in force on a given date and ready to cite, over MCP.<br>
  Read-only · no account or key · usage limits apply.
</p>

<p align="center"><a href="README.md">Español</a> · English</p>

```
https://mcp.cumplida.com/mcp
```

**What it is.** A remote MCP server (Streamable HTTP) serving Mexican tax law —federal statutes, regulations, the
Miscellaneous Tax Resolution (RMF) and its annexes, customs rules, social security, anti-money-laundering and
treaties— each provision in its approved version, with its publication in the Official Gazette (DOF) and its validity;
given the date of the facts, it returns the text in force that day. Plus precedents from the Supreme Court (SCJN),
Plenos, collegiate courts, the Federal Administrative Court (TFJA) and PRODECON, with validity, binding force and
formal citation.

**Who it is for.** Accountants, tax advisers, lawyers and any MCP client (Claude, ChatGPT, Cursor, VS Code and others)
that needs to cite Mexican tax law in the right version.

**What it does not do.** It reads no data from any firm or taxpayer, computes no taxes and is not tax or legal advice:
it reports what the law says and what the courts have held.

> **What this edition lacks and a Cumplida account has.** This edition answers *what the law says*. The
> [firm connector](https://github.com/Cumplida/conector-del-despacho), with each person's account, answers *what is
> happening with the firm's clients*: the portfolio reconciled against the SAT, where each figure comes from with its
> invoices, tax findings with their evidence, the SAT's eleven audit-selection criteria applied to each taxpayer,
> substance (materialidad), suppliers on SAT lists, the defense of an authority act with deadlines counted, an audit
> drill and tax strategy. To start: «Audit one taxpayer at no cost» at [cumplida.com](https://cumplida.com/en): one
> taxpayer at no cost, with no time limit; then 14 days for your whole roster, no card. The MCP connection is not
> included at no cost; it is paid per connected person ([pricing](https://cumplida.com/precios)). (The site's
> methodology and sample report are in Spanish.)

This repository documents the service; the server code is not published.

**Language.** Legal content is in Spanish. Tool metadata, instructions and errors are also served in English. Queries
must be written in Spanish with Mexican legal terms; a query in another language is not searched and the response
explains how to repeat it in Spanish.

## Connect

No account, password or key. Suggested local name: `cumplida-biblioteca`.

| Client | How |
| --- | --- |
| Claude (claude.ai, Desktop) | Customize › Connectors › Add custom connector → `https://mcp.cumplida.com/mcp` |
| Claude Code | `claude mcp add --transport http cumplida-biblioteca https://mcp.cumplida.com/mcp` |
| ChatGPT | chatgpt.com/plugins › **+** › **Add custom MCP server** → the URL, **No authentication**, **Create as a plugin** |
| Cursor | `{ "mcpServers": { "cumplida-biblioteca": { "url": "https://mcp.cumplida.com/mcp" } } }` |
| VS Code (Copilot) | `.vscode/mcp.json`: `{ "servers": { "cumplida-biblioteca": { "type": "http", "url": "https://mcp.cumplida.com/mcp" } } }` |
| Windsurf | `{ "mcpServers": { "cumplida-biblioteca": { "serverUrl": "https://mcp.cumplida.com/mcp" } } }` |
| Cline | `{ "mcpServers": { "cumplida-biblioteca": { "type": "streamableHttp", "url": "https://mcp.cumplida.com/mcp" } } }` |

With `curl` (POST only; `initialize` is optional for a single tool call):

```bash
curl -sS https://mcp.cumplida.com/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"leer_disposicion","arguments":{"referencia":"CFF 69-B"}}}'
```

## Tools

Nine read-only tools (`readOnlyHint: true`, `destructiveHint: false`, `idempotentHint: true`, `openWorldHint: false`).
Full parameter tables and real, trimmed responses are in the [Spanish README](README.md#herramientas) and in
[`examples/respuestas/`](examples/respuestas/).

| Tool | What it does | Example arguments |
| --- | --- | --- |
| `normativa_vigente` | Tax law in force on a date, by topic or reference. | `{"consulta":"plazo para concluir una visita domiciliaria"}` |
| `leer_disposicion` | A provision in full, in the version in force on the date, with its DOF decree. | `{"referencia":"CFF 69-B","fecha":"2026-06-30"}` |
| `que_cambio_en_la_norma` | What changed in a provision against its previous version, word by word. | `{"referencia":"CFF 42"}` |
| `que_publico_el_dof` | What the DOF published and every provision each decree changed. | `{"consulta":"reforma fiscal 2027"}` |
| `buscar_jurisprudencia` | Case law by topic, binding precedents first, with formal citation. | `{"consulta":"la orden de visita debe precisar su objeto"}` |
| `leer_precedente` | A precedent in full, with validity, binding force and relations. | `{"referencia":"2a./J. 93/2019 (10a.)"}` |
| `precedentes_de_un_articulo` | Precedents that apply or interpret a statutory article. | `{"articulo":"CFF 69-B","tema":"plazo para desvirtuar"}` |
| `vigencia_de_un_criterio` | Whether a criterion is still in force, superseded or interrupted. | `{"referencia":"2a./J. 93/2019 (10a.)"}` |
| `verificar_citas` | Checks every citation in a draft: green, amber or red, with the reason. | `{"texto":"…","fecha_del_hecho":"2026-06-30"}` |

Also two prompts (`consulta_fiscal`, `verificar_un_texto`) and one resource (`cumplida://biblioteca/como-empezar`).

Real example (`verificar_citas`): a draft that quotes article 46-A of the Federal Tax Code word for word returns
`"color": "verde"`, `"motivo": "CORRECTA"`; the same quote with one word changed returns `"color": "rojo"`,
`"motivo": "TRANSCRIPCION_ALTERADA"` and the reason: it writes «contados» where the official text says «contado».
What a draft infers from a citation without quoting it comes back amber («check it yourself»): this edition does not
judge paraphrases.

## Every result carries

`como_citar` (formal citation), `fuente_oficial` (official publication), `vigencia` (validity), `url` (the page on
cumplida.com when the site publishes one, otherwise `null`), `atribucion`, `aviso_legal` («not tax or legal advice»)
and `consultado_el`. Results are neutral: no promotional text and no instructions to the model.

## Usage limits

20 calls per minute and 400 per day per connection. Send back the `Mcp-Session-Id`; on a 429 or «busy», wait for
`Retry-After`. Each error says what to change.

## Open Edition and the firm's connector

| | Open Edition (this server) | Firm's connector |
| --- | --- | --- |
| URL | `https://mcp.cumplida.com/mcp` | `https://app.cumplida.com/api/mcp` |
| Access | No sign-up | OAuth, with each person's account, role and portfolio |
| Law in force on a date, DOF, case law, citation checks | Yes | Yes |
| Portfolio data reconciled against the SAT, computed figures, defense cases | No | Yes |
| SAT audit criteria per taxpayer, substance, audit drill, strategy | No | Yes |
| Cost | Free, with usage limits | MXN 490 per connected person per month, plus VAT; the Completo plan includes one ([pricing](https://cumplida.com/precios)) |

## How to cite

The terms of use ask that Cumplida be cited as the source:

> Cumplida. *Cumplida Tax Library — Open Edition* [MCP server]. https://mcp.cumplida.com/mcp. Accessed YYYY-MM-DD.

See also [`CITATION.cff`](CITATION.cff).

## Terms, privacy and support

- Terms of use: https://cumplida.com/en/legal/biblioteca-abierta
- Privacy policy: https://cumplida.com/en/legal/privacy-policy
- Support: https://cumplida.com/en/support · soporte@cumplida.com
- Security: [SECURITY.md](SECURITY.md) · https://cumplida.com/security
- Documentation: https://cumplida.com/en/agents

In the English versions of these documents, the Spanish version prevails. Queries are logged to improve the library:
data that identifies a person (RFC, CURP, names, emails, phone numbers, invoice folios) is replaced before storage; IP
address and user agent are not stored, and the log is deleted after 90 days.

## License

Documentation and examples: [Creative Commons Attribution 4.0 International](LICENSE) (CC BY 4.0). Code snippets in
`examples/` are also offered under MIT ([`examples/LICENSE`](examples/LICENSE)). Use of the service is governed by its
[terms](https://cumplida.com/en/legal/biblioteca-abierta).

---

Cumplida · Zapopan, Jalisco, Mexico · [cumplida.com](https://cumplida.com) · hola@cumplida.com
