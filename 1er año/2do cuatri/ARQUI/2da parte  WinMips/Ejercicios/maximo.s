.data
A: .word 11
B: .word 10
C: .word 0

.code
ld r1, A (r0) ; r1=A
ld r2, B (r0) ; r2=B

slt r3, r1, r2 ; r3=1   SI  r1<r2
bnez r3, mayorB
sd r1, C (r0)
j fin
mayorB: sd r2, C (r0)
fin: halt