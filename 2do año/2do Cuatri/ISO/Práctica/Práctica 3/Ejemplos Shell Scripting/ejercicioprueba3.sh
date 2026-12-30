#!/bin/bash
i=0
while true; do
	let i++
	if [ $i -eq 6 ]; then
		break # Corta el while
	elif [ $i -eg 3 ]; then
		continue # Salta una iteración
	fi
	echo si
done
