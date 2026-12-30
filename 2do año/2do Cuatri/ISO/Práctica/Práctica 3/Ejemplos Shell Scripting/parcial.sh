select accion in Nuevo Salir
do
	case $accion in
		"Nuevo")
			echo "Seleccionado: Nuevo"
			;;
		"Salir")
			exit 0
			;;
	esac
done
