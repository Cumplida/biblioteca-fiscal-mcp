# Dónde dar de alta el conector

Pasos y datos para listar `https://mcp.cumplida.com/mcp` en los directorios de servidores MCP. Revisado el 2026-12-01.
Cada alta la hace quien administra la cuenta de Cumplida en ese sitio.

## Datos comunes

| Campo | Valor |
| --- | --- |
| Nombre en el registro oficial | `com.cumplida/biblioteca` |
| Nombre (español) | Biblioteca fiscal de Cumplida · edición abierta (gratuita) |
| Nombre (inglés) | Cumplida Tax Library — Open Edition (free) |
| URL del servidor | `https://mcp.cumplida.com/mcp` |
| Transporte | Streamable HTTP (`streamable-http`), sin autenticación |
| Versión | 1.6.1 (la que entrega `initialize`) |
| Descripción corta (inglés) | Mexican tax law and case law, in force on a given date and ready to cite. Read-only, no account. |
| Descripción corta (español) | Ley fiscal mexicana y jurisprudencia, vigentes a una fecha y listas para citar. Sólo lectura, sin cuenta. |
| Herramientas (9, sólo lectura) | `normativa_vigente`, `leer_disposicion`, `que_cambio_en_la_norma`, `que_publico_el_dof`, `buscar_jurisprudencia`, `leer_precedente`, `precedentes_de_un_articulo`, `vigencia_de_un_criterio`, `verificar_citas` |
| Repositorio | `https://github.com/Cumplida/biblioteca-fiscal-mcp` |
| Sitio | `https://cumplida.com/agentes` |
| Términos | `https://cumplida.com/legal/biblioteca-abierta` |
| Privacidad | `https://cumplida.com/legal/privacy-policy` |
| Soporte | `https://cumplida.com/soporte` |
| Ícono | `https://cumplida.com/brand/icono-512.png` (512×512) · `assets/icon-512.png` |
| Categorías | Legal · Research · Finance |
| Configuración genérica | `{"mcpServers":{"cumplida-biblioteca":{"type":"http","url":"https://mcp.cumplida.com/mcp"}}}` |

## 1 · Registro oficial de MCP (`registry.modelcontextprotocol.io`)

Estado al 2026-12-01: `com.cumplida/biblioteca` está dado de alta; la última versión publicada es **1.6.0**
(`websiteUrl` `https://cumplida.com/agentes`, sin `repository`). El servidor ya entrega la **1.6.1**. El
[`server.json`](server.json) de este repositorio es la 1.6.1, agrega `repository` y valida contra el esquema
`https://static.modelcontextprotocol.io/schemas/2025-12-11/server.schema.json`.

Los nombres `com.cumplida/*` se autentican por DNS del dominio `cumplida.com`
([guía oficial](https://github.com/modelcontextprotocol/registry/blob/main/docs/modelcontextprotocol-io/authentication.mdx)).

1. Instalar el publicador: `brew install mcp-publisher` (o el binario de las *releases* de
   `modelcontextprotocol/registry`). Comprobar con `mcp-publisher --help`.
2. Si ya existe la llave Ed25519 con la que se publicó la 1.6.0, usar ésa. Si no, crear una y publicar su TXT:

   ```bash
   openssl genpkey -algorithm Ed25519 -out key.pem
   PUBLIC_KEY="$(openssl pkey -in key.pem -pubout -outform DER | tail -c 32 | base64)"
   echo "cumplida.com. IN TXT \"v=MCPv1; k=ed25519; p=${PUBLIC_KEY}\""
   ```

   El registro TXT va en el **ápice** del dominio (`cumplida.com`), no en un subdominio. `key.pem` no se sube a ningún
   repositorio (está en `.gitignore`).
3. Iniciar sesión, desde la carpeta de este repositorio:

   ```bash
   MCP_PRIVATE_KEY="$(openssl pkey -in key.pem -noout -text | sed -n '/priv:/,/pub:/p' | sed '1d;$d' | tr -d ' :\n')" \
     mcp-publisher login dns --domain cumplida.com
   ```

4. Publicar: `mcp-publisher publish` (lee el `server.json` de la carpeta).
5. Comprobar: `curl -s "https://registry.modelcontextprotocol.io/v0.1/servers?search=com.cumplida"`; la 1.6.1 debe
   salir con `"isLatest": true`.

Cada versión nueva del servidor pide subir `version` en `server.json` y repetir los pasos 3 a 5.

## 2 · Glama

Estado al 2026-12-01: la ficha existe y responde
(`https://glama.ai/mcp/connectors/com.cumplida/biblioteca`, la importó del registro oficial). Falta reclamarla.

1. Entrar a `https://glama.ai` con la cuenta de GitHub `Cumplida`.
2. En la ficha, **Claim ownership › Your domain** (`cumplida.com`) y copiar el token.
3. Probar la propiedad con un TXT `_glama-claim.cumplida.com` con ese token, o con el archivo
   `https://cumplida.com/.well-known/glama.json` (hoy responde 404). El archivo [`glama.json`](glama.json) de este
   repositorio declara `"maintainers": ["Cumplida"]`.
4. **Check**. Glama revisa la prueba a diario: no retirar el TXT o el archivo.
5. Dejar que la descripción venga del registro oficial, para que cada versión nueva de `server.json` actualice la
   ficha sola.

## 3 · Smithery

Estado al 2026-12-01: no acepta altas. Su portada dice que Smithery ahora es parte de Arcade y que su proxy MCP y la
identidad administrada cerraron el 31 de octubre; no hay vía para agregar ni reclamar un servidor. Nada que enviar.
Revisar `https://smithery.ai` una vez al mes por si abre otra vía.

## 4 · PulseMCP

Estado al 2026-12-01: altas pausadas. `https://www.pulsemcp.com/submit` dice: «We are not accepting new MCP server or
client submissions right now». Recomienda publicar en el registro oficial, de donde tomará los servidores al reabrir.
Ese requisito ya se cumple; publicar la 1.6.1 (sección 1) deja la ficha correcta para cuando importe. Nada que enviar.

## 5 · mcp.so

Estado al 2026-12-01: `https://mcp.so/submit` responde. Dos vías (leídas el 2026-11-16; confirmar en el sitio antes de
enviar):

- **Gratuita, con revisión:** un *issue* en `https://github.com/chatmcp/mcpso/issues/new`, con la cuenta de GitHub
  `Cumplida`.
- **De pago:** `https://mcp.so/submit` › **Remote Server**; pago único publicado de USD 39, sin revisión.

Título del *issue*:

```
Submit Remote MCP Server: Cumplida Tax Library — Open Edition (free)
```

Cuerpo:

````markdown
- **Name:** Cumplida Tax Library — Open Edition (free)
- **Type:** Hosted MCP server (Streamable HTTP)
- **Endpoint:** https://mcp.cumplida.com/mcp
- **Authentication:** none (public, read-only)
- **Description:** Mexican tax law in force on the date of the facts, with the Official Gazette (DOF) decree behind
  each text, and case law (SCJN, Collegiate Courts, TFJA, PRODECON) with its validity and binding force. Citation
  checker included. Legal content in Spanish.
- **Tools (9, all read-only):** normativa_vigente, leer_disposicion, que_cambio_en_la_norma, que_publico_el_dof,
  buscar_jurisprudencia, leer_precedente, precedentes_de_un_articulo, vigencia_de_un_criterio, verificar_citas
- **Limits:** 20 calls per minute, 400 per day per connection
- **Repository:** https://github.com/Cumplida/biblioteca-fiscal-mcp
- **Website:** https://cumplida.com/agentes
- **Terms:** https://cumplida.com/legal/biblioteca-abierta
- **Privacy:** https://cumplida.com/legal/privacy-policy
- **Official MCP Registry:** com.cumplida/biblioteca
- **Category:** Legal / Research
- **Config:**
  ```json
  { "mcpServers": { "cumplida-biblioteca": { "type": "http", "url": "https://mcp.cumplida.com/mcp" } } }
  ```
````

Comprobar después buscando «cumplida» en `https://mcp.so`.
