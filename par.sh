#!/bin/bash
#script que reciba como parámetros el nombre de archivo, columna de incio, columna fin y que calcular la distancia y saque el promedio de distancias.

# Vamo a cambiarlo 

echo "Inserte el archivo y las columnas forward y reverse, en este orden: Archivo forward Reverse"

arch=$1
colF=$2
colR=$3
tot=$(awk [ -v F="$colF" ] '{print "$colF"}' "$arch" | wc -l)

if [ -z "$arch" ]; then
        echo "No se ingreso documento"
        exit 1
fi

awk [ -v colRe="$colR" ] [ -v colFo="$colF" ] [ -v archi="$arch" ] 'BEGIN{ s = 0 }; { s += ($colRe-$colFo) }; END{ print "Mean: " s/NF };' "$archi"

