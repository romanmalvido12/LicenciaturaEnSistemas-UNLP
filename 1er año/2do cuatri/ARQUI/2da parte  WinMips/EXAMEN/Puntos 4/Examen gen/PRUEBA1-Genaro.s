;escribir un programa que lea una arreglo (tabla1) de N datos y genere una tabla2 de N-1 elementos. El primer numero de tabla2 sera
;el promedio de los numeros 1 y 2 de tabla 1, el segundo numero de tabla2 sera el promedio entre el segundo y tercer numero de tabla1 etc...
;EL CALCULO DEL PROMEDIO SE DEBE CALCULAR EN UNA SUBRUTINA
;UNA VEZ TERMINADA LA TABLA2, SE GUARDA EN MEMORIA
;Y TODOS SUS ELEMENTOS SE DEBEN MOSTRAR EN PANTALLA (imprimir los 6 elementos en una subrutina)
.data
CONTROL: .word 0x10000
DATA: .word 0x10008
tabla1: .word 2, 4, 2, 8, 10, 8
tabla2: .word 0, 0, 0, 0, 0

.code
ld $s6, CONTROL ($0)
ld $s7, DATA ($0)
daddi $s0, $s0, 6 ;necesito un puntero para la tabla1, lo uso en un $s para que si una subrutina lo usa que lo guarde antes para que no rompa el programa




HALT


CALCULAR:   


            jr $ra

IMPRIMIR:   

            jr $ra