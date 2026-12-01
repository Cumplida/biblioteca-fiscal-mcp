#!/usr/bin/env sh
# Dos llamadas a la Biblioteca fiscal de Cumplida (edición abierta), sólo con curl.
# Sin cuenta ni llave. Límite: 20 llamadas por minuto y 400 al día por conexión.
# Uso: sh ejemplos/llamar.sh
set -eu

URL="https://mcp.cumplida.com/mcp"

llamar() {
  # $1 = herramienta, $2 = argumentos en JSON
  curl -sS --fail-with-body "$URL" \
    -H 'Content-Type: application/json' \
    -H 'Accept: application/json' \
    -A 'ejemplo-biblioteca-fiscal/1.0' \
    -d "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/call\",\"params\":{\"name\":\"$1\",\"arguments\":$2}}" |
    head -c 1500
  printf '\n\n'
}

echo "1) leer_disposicion: artículo 27 de la LISR como regía en marzo de 2023"
llamar leer_disposicion '{"referencia":"LISR 27","periodo":"2023-03"}'

echo "2) buscar_jurisprudencia: criterios de PRODECON sobre la devolución del saldo a favor de IVA"
llamar buscar_jurisprudencia '{"consulta":"devolución saldo a favor IVA","fuentes":["PRODECON"],"limite":2}'
