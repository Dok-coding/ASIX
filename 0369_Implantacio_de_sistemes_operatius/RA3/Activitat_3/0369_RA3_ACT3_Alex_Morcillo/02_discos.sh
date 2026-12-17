#!/bin/bash

FITXER="informe_discos.txt"
LLINDAR=80

{
    echo "=== INFORME D'OCUPACIÓ DE DISCOS ($(date '+%d/%m/%Y %H:%M')) ==="
    echo ""
    df -h -x tmpfs -x devtmpfs -x squashfs --output=source,target,size,used,avail,pcent
    echo ""
    echo "=== COMPROVACIÓ D'ALERTES (LLINDAR: ${LLINDAR}%) ==="

    alerta=0

    while read -r particio us muntatge; do
        percentatge=${us%\%}
        if [ "$percentatge" -gt "$LLINDAR" ]; then
            echo "[AVÍS] La partició $particio ($muntatge) supera el ${LLINDAR}% d'ocupació (${percentatge}%)."
            alerta=1
        fi
    done < <(df -x squashfs --output=source,pcent,target | grep '^/dev/')

    if [ "$alerta" -eq 0 ]; then
        echo "Estat correcte: cap partició supera el ${LLINDAR}% d'ocupació."
    fi
} | tee "$FITXER"

