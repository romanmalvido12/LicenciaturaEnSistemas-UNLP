.data
A: .word 2
B: .word 4
S: .word 0
P: .word 0
D: .word 0

.code
LD r1, A (r0)   
LD r2, B (r0)
DADD r5, r1, r2 
DMUL r10, r1, r2 
DADDI r6, r10, 2
DMUL r11, r1, r1
DDIV r7, r11, r2
SD r5, S (r0)
SD r6, P (r0) 
SD r7, D (r0) 
halt