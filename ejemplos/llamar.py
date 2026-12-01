#!/usr/bin/env python3
"""Dos llamadas encadenadas a la Biblioteca fiscal de Cumplida (edición abierta).

Sólo biblioteca estándar de Python 3.8 o posterior. Sin cuenta ni llave.
Límite: 20 llamadas por minuto y 400 al día por conexión.

1. initialize: abre la sesión y guarda el Mcp-Session-Id que pide el servidor.
2. normativa_vigente: busca la disposición vigente en una fecha.
3. leer_disposicion: lee completa la versión que devolvió el paso 2, por su version_id.

Uso: python3 ejemplos/llamar.py
"""
import json
import urllib.request

URL = "https://mcp.cumplida.com/mcp"
sesion = None


def rpc(metodo, parametros, id_=1):
    global sesion
    cuerpo = {"jsonrpc": "2.0", "id": id_, "method": metodo, "params": parametros}
    cabeceras = {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": "ejemplo-biblioteca-fiscal/1.0",
    }
    if sesion:
        cabeceras["Mcp-Session-Id"] = sesion
    peticion = urllib.request.Request(
        URL, data=json.dumps(cuerpo).encode("utf-8"), headers=cabeceras, method="POST"
    )
    with urllib.request.urlopen(peticion, timeout=60) as respuesta:
        sesion = respuesta.headers.get("Mcp-Session-Id") or sesion
        datos = json.loads(respuesta.read().decode("utf-8"))
    if "error" in datos:
        raise SystemExit(f"Error del servidor: {datos['error']}")
    return datos["result"]


def herramienta(nombre, argumentos):
    resultado = rpc("tools/call", {"name": nombre, "arguments": argumentos})
    if resultado.get("isError"):
        raise SystemExit(f"{nombre}: {resultado['content'][0]['text']}")
    estructurado = resultado.get("structuredContent")
    if estructurado is not None:
        return estructurado
    return json.loads(resultado["content"][0]["text"])


inicio = rpc(
    "initialize",
    {
        "protocolVersion": "2025-06-18",
        "capabilities": {},
        "clientInfo": {"name": "ejemplo-biblioteca-fiscal", "version": "1.0"},
    },
)
print("Servidor:", inicio["serverInfo"]["title"], inicio["serverInfo"]["version"])

busqueda = herramienta(
    "normativa_vigente",
    {"consulta": "plazo para concluir una visita domiciliaria", "fecha": "2026-06-30", "limite": 1},
)
primera = busqueda["disposiciones"][0]
print("Encontrada:", primera["clave"], "vigente desde", primera["vigente_desde"])

texto = herramienta("leer_disposicion", {"version_id": primera["version_id"]})
print("Cómo citar:", texto["como_citar"])
print("Fuente oficial:", texto["fuente_oficial"])
print("Texto:", texto["texto"][:400], "[…]")
print(texto["aviso_legal"])
