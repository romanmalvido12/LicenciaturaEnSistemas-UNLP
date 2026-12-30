.data
TABLA1: .word 1, 2, 6, 3, 4, 5, 10, 11
CANT: .word 8
LIMITE: .word 3
RES: .word 0
TABLA2: .word 0

.code
        ld $t0, CANT ($0)
        ld $t1, LIMITE ($0)
        dadd $t2, $0, $0
        ;--------
        dadd $t4, $0, $0
LOOP:   ;--------
        slt $t6, $t1, $t5
        beqz $t6, FUERA
        daddi $t2, $t2, 1
        sd $t5, TABLA2 ($t4)
        daddi $t4, $t4, 8
FUERA:  daddi $t3, $t3, 8
        ;--------
        bnez $t0, LOOP
        sd $t2, RES($0)
        HALT