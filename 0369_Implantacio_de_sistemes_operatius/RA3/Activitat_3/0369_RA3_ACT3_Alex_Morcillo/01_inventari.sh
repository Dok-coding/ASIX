#!/bin/bash

echo "=== ESTAT DEL SISTEMA ==="
echo "Equip:        $(hostname)"
echo "Distribució:  $(lsb_release -ds)"
echo "Kernel:       $(uname -r)"
echo "Data actual:  $(date '+%d/%m/%Y %H:%M:%S')"
echo "Temps encès:  $(uptime -p)"

