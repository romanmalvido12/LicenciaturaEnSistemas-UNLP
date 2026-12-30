#!/bin/bash
echo "Ingrese 2 numeros"
read num1 num2
echo "La suma de los numeros es: $(( num1 + num2 ))"
echo "La multiplicacion de los numeros es: $(( num1 * num2 ))"
if [ $num1 -gt $num2 ] 
then
	echo "El mayor de los numeros es: $num1"
elif [ $num2 -gt $num1  ]
then
		echo "El mayor de los numeros es: $num2"
else 
	echo "$num1 y $num2 son iguales"
fi

	
