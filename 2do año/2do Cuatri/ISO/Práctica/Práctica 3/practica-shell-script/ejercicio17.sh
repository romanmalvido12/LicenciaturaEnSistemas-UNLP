#!/bin/bash


ruta=$(pwd)   # guardo la ruta actual en ruta

echo "$ruta"   

for archivo in *   # para cada archivo que esta en la ruta
do
	if [ -f "$archivo" ] 
	then
		echo "$archivo" | tr -d 'a' | tr 'a-zA-Z' 'A-Za-z'
	fi
done
