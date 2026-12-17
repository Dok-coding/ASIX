#!/bin/bash

while true; do
    clear
    echo "=================================="
    echo "      MONITORITZACIO LINUX"
    echo "=================================="
    echo ""
    echo "1. Consultar processos actius"
    echo "2. Consultar memoria RAM"
    echo "3. Consultar carrega del sistema"
    echo "4. Consultar espai dels discos"
    echo "5. Sortir"
    echo ""
    read -rp "Selecciona una opcio: " opcio
    echo ""

    case "$opcio" in
        1)
            ps aux
            ;;
        2)
            free -h
            ;;
        3)
            uptime
            ;;
        4)
            df -h
            ;;
        5)
            echo "Sortint del monitor del sistema..."
            exit 0
            ;;
        *)
            echo "[ERROR] Opció no vàlida. Tria un número de l'1 al 5."
            ;;
    esac

    echo ""
    read -rp "Prem [ENTER] per tornar al menú..."
done

