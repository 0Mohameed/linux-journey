#!/bin/bash


CIBLES="127.0.0.1 8.8.8.8 google.com"
ECHEC=0

for CIBLE in $CIBLES; do
    if ping -c 1 -W 2 "$CIBLE" > /dev/null 2>&1; then
        echo "$CIBLE : OK"
    else
        echo "$CIBLE : ECHEC"
        ECHEC=1
    fi
done

exit $ECHEC
