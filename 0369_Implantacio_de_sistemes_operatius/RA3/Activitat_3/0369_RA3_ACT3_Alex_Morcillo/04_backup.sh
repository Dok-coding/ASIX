#!/bin/bash

DESTI="backups"
DATA=$(date '+%Y-%m-%d')
ARXIU="backup_${DATA}.tar.gz"

read -rp "Introdueix el nom del directori a copiar: " directori

if [ ! -d "$directori" ]; then
    echo "[ERROR] El directori '$directori' no existeix o no és vàlid." >&2
    exit 1
fi

mkdir -p "$DESTI"

if tar -czf "${DESTI}/${ARXIU}" "$directori"; then
    echo "[OK] Còpia creada correctament a: ${DESTI}/${ARXIU}"
else
    echo "[ERROR] S'ha produït un error durant la compressió." >&2
    exit 1
fi

