#!/bin/bash

FICHIER="/etc/passwd"

echo "=== Nombre de lignes ==="
wc -l < "$FICHIER"

echo
echo "=== 5 premieres lignes ==="
head -n 5 "$FICHIER"

echo
echo "=== 3 dernieres lignes ==="
tail -n 3 "$FICHIER"

echo
echo "=== Noms d'utilisateur des 3 premieres lignes ==="
head -n 3 "$FICHIER" | cut -d: -f1
