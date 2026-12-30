.data
CONTROL: .word 0x10000       ; CONSTANTES DE CONTROL
DATA: .word 0x10008          ; Y DATA, SIEMPRE SE DECLARAN


.code
LD $s0, CONTROL ($0)    ; $s0 = control
LD $s1, DATA ($0)       ; $s1 = data

DADDI $t0, $zero, -85
SD $t0, O ($s1)         ; Mando el dato a imprimir a DATA

DADDI $t0, $0, 2
SD $t0, O ($s0)         ; CONTROL = 2  (numero con coma)

DADDI $t0, $zero, 6                     ;el 6 en data limpia la terminal
SD $t0, O ($0) 5 CONTROL = 6 (Limpia)
HALT