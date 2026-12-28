#!/usr/bin/env bash

set -euo pipefail

FILE="${1:-/etc/passwd}"

echo "================================"
echo "       SYSTEM CHECK"
echo "================================"

if [[ ! -e "$FILE" ]]; then
	echo "[ERROR] El archivo no existe: $FILE"
	exit 1
fi

if [[ ! -f "$FILE" ]]; then
	echo "[ERROR] La ruta no es un archivo regular: $FILE" >&2
	exit 2
fi

if [[ "$EUID" -eq 0 ]]; then
	echo "[OK] Ejecutando como root"
else
	echo "[WARNING] No estás ejecutando como root"
fi

if [[ -r "$FILE" ]]; then
	echo "[OK] El archivo tiene permisos de lectura"

else
	echo "[WARNING] No tienes permisos de lectura" >&2
	exit 2
fi

echo "================================"
echo "          CHECK END"
echo "================================"

exit 0
