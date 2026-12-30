#!/bin/bash

if [ $# -ne 1 ]
then
	echo "Ingrese un solo usuario a corroborar"
	exit 1
fi



while true
do
	if  who | grep -w "$1" 
	then
		echo "Usuario $1 logueado en el sistema"
		exit 0
	fi
sleep 10
done
