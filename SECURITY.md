# Seguridad

## Alcance

Este repositorio sólo documenta el servidor MCP público `https://mcp.cumplida.com/mcp`; no contiene su código. El servidor es de sólo lectura, no pide credenciales y no lee datos de ningún despacho ni de ningún contribuyente.

## Cómo reportar una vulnerabilidad

Escriba a **soporte@cumplida.com** con el asunto «Seguridad: biblioteca-fiscal-mcp» e incluya:

- la entrada o la petición exacta que reproduce el problema;
- lo que esperaba y lo que obtuvo;
- la fecha y la hora, con zona horaria, en que lo observó.

No abra un *issue* público para una vulnerabilidad y no incluya datos personales ni de terceros. Cumplida acusa recibo
en un plazo de cinco días hábiles y da seguimiento por el mismo correo. La política general de seguridad de Cumplida
está en [cumplida.com/security](https://cumplida.com/security).

## Versiones con soporte

La versión del servidor que anuncia `server.json` (la que responde en `https://mcp.cumplida.com/mcp`).

## Fuera de alcance

Los límites de uso (20 llamadas por minuto y 400 al día por conexión) y las respuestas 429 son el comportamiento esperado. Un error en el texto de una disposición o de un precedente no es una vulnerabilidad: repórtelo con la plantilla «Error en un texto legal o en un dato» o en [cumplida.com/soporte](https://cumplida.com/soporte).
