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


; TODO LO DE ARRIBA ES EL PP


mayus:  daddi $sp, $sp, -16 ;bajo 2 lugares en el sp
        sd $ra, 0 ($sp) ;guardo en el menor a $ra
        sd $s0, 8($sp)  ;guardo en el que le sigue el $s0 porque lo quiero usar en el siguiente loop
        daddi $s0, $0, $a0 ;el $a0 que se paso como parametro se convertira en un puntero de tipo $s0 para que la subrutina que se ejecuta luego no me pise el valor con el que recorro la cadena, porque si usara el mismo $a0 del que viene el parametro se pisaria
        
        ;Salvo ra porque al llamar a una subr dentro de otra subr se pisarian
        ;Y salvo s0 porque es el puntero importante en donde tengo el offset de cadena y no lo quiero perder 

loop:  lbu  
       beq
     jal mayuscuu  ;llama a la otra subr "mayusculas"
       sb 
       daddi 
       j loop 

fin: ld $ra, 0($sp)  ;popeo el $ra
     ld $s0, 8($sp)  ;popeo el $s0
     daddi $sp, $0, 16
jr $ra 









DATO: 
;para hacer un push, es decir, guardar en pila antes de una subrutina algun $s0/$ra debo
;1) Inicializar el SP: 
daddi $sp, $0, 0x400 ;aca el SP apunta al tope de la pila. Luego con 
daddi $sp, $0, -8 ;corro el SP 1 posicion para arriba y escribo ahi lo que guardo, obviamente con SD
sd $s0, $0 ($sp) ;guardo LO QUE ESTA EN $s0 en la direccion $SP
