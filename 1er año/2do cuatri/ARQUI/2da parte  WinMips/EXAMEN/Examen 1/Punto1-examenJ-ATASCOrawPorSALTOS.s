;Punto 1

.data
DATO: .word 3
.code
        ld $t1, DATO ($0)
        daddi $t0, $0, 0
        daddi $t2, $0, 3
loop:   dadd $t0, $t0, $t1
        daddi $t2, $t2, -1
        bnez $t2, loop
        HALT