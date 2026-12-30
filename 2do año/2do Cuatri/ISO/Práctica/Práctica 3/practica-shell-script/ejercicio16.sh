#!/bin/bash

if [ "$#" -ne 1 ]
then
	echo "No se han ingresado la cantidad de parametros correctos"
	exit 1
fi

usuario=$(whoami)

echo $usuario > reporte.txt

variable=$(find /Users/"$usuario"/* -type f -name "*.$1" | wc -l)

resultado="$usuario | Cantidad de archivos: $variable"

echo $resultado >> reporte.txt
 

