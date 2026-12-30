;JAL = CALL
.data
resultado: .word 0
.code
daddi r4, r0, 10  ;pasaje de parametros antes del call
daddi r5, r0, 20  ;pasaje de parametros antes del call
jal sumar 
sd r2, resultado (r0)
halt


sumar: dadd r2, r4, r5
       jr r31

