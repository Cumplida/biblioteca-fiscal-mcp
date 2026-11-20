# Seguridad

## Alcance

Este repositorio sólo documenta el servidor MCP público `https://mcp.cumplida.com/mcp`; no contiene su código. El
servidor es de sólo lectura, no pide credenciales y no lee datos de ningún despacho ni de ningún contribuyente.

## Cómo reportar una vulnerabilidad

Escriba a **soporte@cumplida.com** con el asunto «Seguridad: biblioteca fiscal», con:

- la petición exacta (método, cabeceras y cuerpo) que reproduce el problema;
- lo que se esperaba y lo que se obtuvo;
- la fecha y hora (con zona horaria) en que se observó.

No abra un *issue* público para una vulnerabilidad. No incluya datos personales ni de terceros.

Cumplida acusa recibo y da seguimiento por el mismo correo. La política general de seguridad de Cumplida está en
https://cumplida.com/security.

## Fuera de alcance

- Los límites de uso (20 llamadas por minuto y 400 al día por conexión) y las respuestas 429 son el comportamiento
  esperado.
- Un error en el texto de una disposición o de un precedente no es una vulnerabilidad: repórtelo con la plantilla
  «Error en un texto legal» o en https://cumplida.com/soporte.
