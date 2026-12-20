#!/bin/bash


RAPPORT="rapport.txt"

echo "Date : $(date)" > "$RAPPORT"
echo "Repertoire courant : $(pwd)" >> "$RAPPORT"
echo "Nombre de fichiers : $(find . -maxdepth 1 -type f | wc -l)" >> "$RAPPORT"

cat "$RAPPORT"
