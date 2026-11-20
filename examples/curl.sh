#!/usr/bin/env sh
# Una petición por herramienta de la Biblioteca fiscal de Cumplida (edición abierta).
# Sin cuenta ni llave. Límite: 20 llamadas por minuto y 400 al día por conexión.
# Uso: sh curl.sh   (o copie la petición que necesite)

URL="https://mcp.cumplida.com/mcp"

llamar() {
  curl -sS "$URL" \
    -H 'Content-Type: application/json' \
    -H 'Accept: application/json' \
    -A 'ejemplo-biblioteca-fiscal/1.0' \
    -d "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/call\",\"params\":{\"name\":\"$1\",\"arguments\":$2}}"
  echo
}

# Ley vigente al día del hecho
llamar normativa_vigente '{"consulta":"plazo para concluir una visita domiciliaria","limite":2}'

# Leer completa una disposición, en la versión que regía una fecha
llamar leer_disposicion '{"referencia":"CFF 69-B","fecha":"2026-06-30"}'

# Qué cambió en la norma
llamar que_cambio_en_la_norma '{"referencia":"CFF 42"}'

# Qué publicó el DOF y qué cambió
llamar que_publico_el_dof '{"consulta":"reforma fiscal 2027"}'

# Buscar precedentes, sólo obligatorios
llamar buscar_jurisprudencia '{"consulta":"la orden de visita debe precisar su objeto","solo_obligatoria":true,"limite":2}'

# Leer un precedente
llamar leer_precedente '{"referencia":"2a./J. 93/2019 (10a.)"}'

# Precedentes de un artículo
llamar precedentes_de_un_articulo '{"articulo":"CFF 69-B","tema":"plazo para desvirtuar","limite":2}'

# ¿Sigue vigente este criterio?
llamar vigencia_de_un_criterio '{"referencia":"2a./J. 93/2019 (10a.)"}'

# Verificar las citas de un texto (la transcripción literal, entre comillas: sale en verde)
llamar verificar_citas '{"texto":"Conforme al artículo 46-A del Código Fiscal de la Federación, \"Las autoridades fiscales deberán concluir la visita que se desarrolle en el domicilio fiscal de los contribuyentes o la revisión de la contabilidad de los mismos que se efectúe en las oficinas de las propias autoridades, dentro de un plazo máximo de doce meses contado a partir de que se notifique a los contribuyentes el inicio de las facultades de comprobación\".","fecha_del_hecho":"2026-06-30"}'
