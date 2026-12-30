;vector de 5 numeros, usar un loop para recorrerlo e ir sumando los numeros, luego guardar en C el resultado

.data
V: .word 10, 8, 2, 6, 4
C: .word 0
.code
daddi r10, r0, 5;contador de veces que loopea (y que decrementa 1 cada vez)
daddi r5, r0, 0 ;inicializo el registro que contiene el resultado

daddi r1, r0, 0  ;r1 es el puntero, lo inicializo en 0

loop: ld r2, V (r1) ; leo nro en r2
    dadd r5, r5, r2 ;sumo en r5
    daddi r1, r1, 8  ;paso al siguiente nro del vector
    daddi r10, r10, -1
    bnez r10, loop
sd r5, C(r0)

halt