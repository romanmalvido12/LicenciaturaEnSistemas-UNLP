select nro in Hola Chau    # Hola tendrá un 1 y Chau un 2 en la terminal
do
	case $nro in
		"Hola")
			echo "Bienvenido!"
			;;
		"Chau")
			echo "Bueno chau"
			exit 0
			;;
	esac  # case al reves, aca terminan los casos del case, asi como if y fi
done

