#!/bin/bash
echo "La suma de los numeros es: $(( $1 + $2 ))"
echo "La multiplicacion de los numeros es: $(( $1 * $2 ))"
if [ $1 -gt $2 ]
then
        echo "El mayor de los numeros es: $1"
elif [ $2 -gt $1  ]
then
	echo "El mayor de los numeros es: $2"
else
        echo "$1 y $2 son iguales"
fi
