;pasar a mayusculas todos los caracteres de la cadena
; ESTE EJERCICIO ES IMPORTANTE PORQUE IMPLICA UNA SUBRUTINA
; LLAMANDO A OTRA
.data
cadena: .asciiz "Hola"
.code
daddi $sp, $0, 0x400  ;inicializo el sp porque voy a usar la pila
daddi $a0, $0, cadena ;a0 = offset de cadena
JAL mayus; jal = call
halt

mayus: daddi $sp, $sp, -16 ;le saco a sp 16
sd $ra, 0 ($sp)
sd $s0, 8($sp)