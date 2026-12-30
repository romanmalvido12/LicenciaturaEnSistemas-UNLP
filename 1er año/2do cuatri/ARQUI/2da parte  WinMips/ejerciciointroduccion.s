;Escribir un algoritmo que multiplique 2 VAR y guarde el resultado en la VAR RES 

.data
NUM1: .word 10
NUM2: .word 5
RES: .word 0

;arranca el programa con .code
;NO puedo realizar operac aritmeticas con las VARIABLES QUE DECLARE, las tengo q pasar a registros
;Lo hago con LD
.code
LD R1, NUM1 (r0)  ;guardo en r1 lo que esta en NUM1 sin desplazamiento
LD R2, NUM2 (r0) 

;multiplico
DMUL r3, r2, r1   ;hago la multiplicacion y la guardo en r3
;ahora almacenamos en RES el r3
SD r3, RES (r0)
halt