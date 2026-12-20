#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage : $0 PID"
    exit 1
fi

PID="$1"

if ! ps -p "$PID" > /dev/null 2>&1; then
    echo "Le processus $PID n'existe pas"
    exit 2
fi

echo "PID : $PID"
echo "Nom : $(ps -p "$PID" -o comm=)"
kill "$PID"
echo "Signal d'arrêt envoyé au processus $PID."
