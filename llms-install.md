# Instalación de la Biblioteca fiscal de Cumplida (para un agente que instala servidores MCP)

Servidor MCP remoto, sin instalación local, sin cuenta, sin llave y sin variables de entorno.

- Nombre: `cumplida-biblioteca`
- Transporte: Streamable HTTP
- URL: `https://mcp.cumplida.com/mcp`
- Autenticación: ninguna

## Pasos

1. Agregue al archivo de configuración MCP del cliente la entrada siguiente (en Cline, `cline_mcp_settings.json`):

   ```json
   {
     "mcpServers": {
       "cumplida-biblioteca": {
         "type": "streamableHttp",
         "url": "https://mcp.cumplida.com/mcp",
         "disabled": false,
         "autoApprove": []
       }
     }
   }
   ```

   Sin `"type"`, Cline intenta SSE; este servidor usa Streamable HTTP.

2. Compruebe la conexión llamando a `leer_disposicion` con `{"referencia":"CFF 69-B"}`. Debe devolver el texto del
   artículo 69-B del Código Fiscal de la Federación con `vigencia`, `fuente_oficial` y `como_citar`.

3. Las nueve herramientas son de sólo lectura; pueden aprobarse de forma automática si el usuario lo desea.

## Notas

- Las consultas van en español, con los términos legales mexicanos.
- Límite: 20 llamadas por minuto y 400 al día por conexión. Ante un 429, espere `Retry-After`.
- No es asesoría fiscal ni legal. Términos: https://cumplida.com/legal/biblioteca-abierta
