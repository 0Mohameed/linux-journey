#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage : $0 NOM_DU_PAQUET"
    exit 1
fi

PAQUET="$1"


if dpkg -s "$PAQUET" > /dev/null 2>&1; then
    echo "Le paquet $PAQUET est déjà installé"
    exit 2
fi


sudo apt install -y "$PAQUET"
echo "Paquet $PAQUET installé"
