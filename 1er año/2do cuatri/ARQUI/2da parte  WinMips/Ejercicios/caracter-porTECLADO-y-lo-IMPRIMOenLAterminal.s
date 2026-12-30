.data
CONTROL: .word 0x10000
DATA: .word  0x10008
CARACTER: .byte O

.code
LWU $s0, CONTROL ($0)  ; $s0 = CONTROL
LWU $s1, DATA ($0)     ; $s1 = DATA

; leo caracter POR TECLADO poniendo 9 en control *se abre la terminal*
DADDI $t1, ($0), 9
SD $t1, 0 ($s0)        ;CONTROL = 9

; La CPU guarda el caracter en DATA, lo tomo en una T y guardo con sd en alguna var
LBU $t1, O ($t1)          ;Tomo caracter en $t1
SB $t1, CARACTER ($0)  ;Guardo $t1 en la var

; La direccion de CARACTER la pongo en $s3 para mandarla a DATA
DADDI $s3, $0, CARACTER   ; tomo en $s3 el offset del caracter
SD $s3, 0($s1)              ; mando a DATA el offset

; Imprimimos caracter que ya esta en data, como si fuera un string 
DADDI $t1, $0, 4
SD $t1, 0($s0)        ; CONTROL = 4

HALT