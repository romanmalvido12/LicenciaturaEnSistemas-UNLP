#!/bin/bash
if [ $# -ne 3 ] 
then
echo "Argumentos faltantes"
exit 1
fi

if   [ "$1" != "+" ]  &&  [ "$1" != "*" ]  &&  [ "$1" != "-" ]  &&  [ "$1" != "/" ] 
then
echo "El primer argumento no es valido"
exit 1
fi

case $1 in
	"+")
	echo "La suma de los numeros es: $(( $2 + $3 ))"
	;;
	"-")  
        echo "La resta de los numeros es: $(( $2 - $3 ))"  
        ;;
	"*")  
        echo "La multiplicacion de los numeros es: $(( $2 * $3 ))"  
        ;;
	"/")  
        echo "La division de los numeros es: $(( $2 / $3 ))"  
        ;;
	*)
        echo "No se ingreso un operando valido"
        ;;	
esac

