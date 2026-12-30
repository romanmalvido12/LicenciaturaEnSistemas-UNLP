;a) Lee 2 números A y B de la memoria de datos, y calcula S, P y D, que luego se guardan en la memoria de datos.
;S = A + B
;P = 2 + (A*B)
;D = A^2 / B
.data
A: .word 2
B: .word 4
S: .word 0
P: .word 0
D: .word 0

.code
LD r1, A (r0)   ;leo en el registro r1, la variable A con desplazamiento (r0)
LD r2, B (r0)
DADD r5, r1, r2 ;r5 = S
DMUL r10, r1, r2 ;r6 = P
DADDI r6, r10, 2
DMUL r11, r1, r1;r7 = D
DDIV r7, r11, r2
SD r5, S (r0) 
SD r6, P (r0) 
SD r7, D (r0) 
halt


;b) Dadas dos variables A y B de la memoria, calcula y almacena C
;if A == 0:
;C = 0
;else:
;if A > B:
;C = A * 2
;else:
;C = B
;c) Calcula el factorial de N, y lo guarda en F
;F = 1
;for i=1..N:
;F = F * i