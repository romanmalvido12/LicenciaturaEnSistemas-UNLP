;ESCRIBIR UN PROGRAMA que permita ingresar una cadena de texto por teclado (4 en control, declarar variable vacia) y luego se reemplazen todas las letras Mayusculas por minusculas.
;El PP debe invocar una subrutina LEER que recibe por parametro el offset de la cadena y termina cuando se lee un punto (para comparar cuando termina hay que declarar una constante "." )

.data
CONTOL: .word 0x10000
DATA: .word 0x10008
PUNTO: .ascii "."
CADENA: .ascii " "

.code
daddi $sp, $0, 0x400                  ; inicializo PILA
ld $s6, CONTROL ($0)                  ; S6 = CONTROL
ld $s7, DATA ($0)                     ; S7 = DATA
daddi $a0, $0, CADENA                 ; $a0 = CADENA (paso parametro que me pide)
jal LEER
daddi $a0, $0, CADENA                 ; $a0 = CADENA (paso parametro que me pide)
jal CAMBIAR
daddi $t6, $0, 4                      ; t6 = 4
sd $a0, DATA($0)                      ; a0 tiene la cadena
sd $t6, CONTROL($s0)                  ; control = 4 (string en pantalla)
halt



LEER:       daddi $sp, $sp, -8          ; hago lugar PILA
            sd $a0, 0 ($sp)             ; guardo el parametro en la PILA
            dadd $t0, $a0, $0           ; paso ese parametro de un A a un T    t0=CADENA
         
            daddi $t1, $0, 9            ; $t1 = 9
            ld $t2, PUNTO ($0)          ; $t2 = PUNTO
           
looplectura:beq $a0, $t2, salir         
            sd $t1, 0 ($s6)             ; leo caracter   9 a CONTROL
            lb $t3, 0 ($s7)             ; DATA (caracter leido) lo paso a t3 (1 byte)
            sb $t3, CADENA ($0)         ; t3 paso a CADENA
            daddi $a0, $a0, 8           ; aumento cadena
            jr looplectura    ;itera hasta que se lea un punto
            
    salir:  ld $a0, 0 ($sp)      ;salir repone valor en a0 (PILA) y aumenta sp
            daddi $sp, $sp, 8   
            jr $ra






CAMBIAR:    daddi $sp, $sp, -16 ; hago lugar en la pila                                          ; 
            sd $a0, 0($sp) ; guardo en la pila $a0                                               ;   ;
            sd $ra, 8($sp) ; guardo $ra en la pila (porque esta sub llama a otra dentro)         ;   ;     4 instr de PILA
            dadd $t0, $0, $a0 ; $t0 = $a0. Libero $a0                                            ;

bucle:      lbu $a0, 0($t0)        ; cargo un byte del primer caracter de la cadena
            beqz $a0, fin          ; si el caracter leido es 0 en ascii (nulo, es decir que se acabo la cadena) salta a fin
            jal ES_MAYUSCULA       ; si el caracter es valido pregunta si es mayus
            beqz $v0, sig          ; si ya es minuscula salto
            daddi $a0, $0, 0x20    ; si es mayus lo convierto a minuscula
            sb $a0, 0($t0)         ; actualizo el ch en la cadena
sig:        daddi $t0, $t0, 1          ; avanzo (t0 + 1)
            j bucle                    ; y salto


fin:        ld $a0, 0($sp)         ; rescato $a0 de la pila                    ;
            ld $ra, 8($sp)         ; rescato $ra de la pila                    ;   ;  3 instr de PILA - liberar a0
            daddi $sp, $sp, 16     ; restauro la pila al valor original        ; 
            jr $ra                                                             
