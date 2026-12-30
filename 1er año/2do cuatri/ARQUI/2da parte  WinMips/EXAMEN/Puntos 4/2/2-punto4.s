	.data
CONTROL:	.word 0x10000
DATA:		.word 0x10008

azul:		.byte 0, 0, 255, 0
datos:		.word 35, 20, 70, 20, 1, 1, -10, 5, 20, 30, -3, 10, 12, 20

	.code
	
	ld $s0, CONTROL($zero)
	ld $s1, DATA($zero)
	daddi $sp, $zero, 0x400
	lwu $t1, azul($zero)
	sw $t1, 0($s1)
	daddi $a0, $zero, datos  ; a0 offset DATOS
	daddi $s2, $zero, 7      ; s2 CONTADOR de pares
	jal GRAFICAR
	halt

GRAFICAR:	beqz $s2, fin
		ld $a1, 0($a0)             ;pongo en un T las coordenadas
		ld $a2, 8($a0)
			daddi $sp, $sp, -8     ;push $ra
			sd $ra, 0($sp)
		jal EN_RANGO
			ld $ra, 0($sp)         ;pop $ra
			daddi $sp, $sp, 8
		beqz $v1, sig              ;si no esta en rango salto
		sb $a1, 5($s1)             ;si esta en rango grafico poniendo las coordenadas en DATA
		sb $a2, 4($s1)
		daddi $t1, $zero, 5        
		sd $t1, 0($s0)             ; control = 5
sig:		daddi $a0, $a0, 16     ; paso al siguiente par aumentando 16 el puntero de la lista
		daddi $s2, $s2, -1         ; decremento el contador
		j GRAFICAR
fin:		jr $ra


; verifica si las coordenadas estan entre 0 y 49


EN_RANGO:			daddi $v1, $zero, 0    ;inicializo la devoluvion en 0 (asumo que NO esta en rango)
		daddi $t0, $zero, 50       
		slt $v0, $a1, $t0         
		beqz $v0, fuera            
		slt $v0, $a2, $t0          
		beqz $v0, fuera
		daddi $t0, $zero, -1
		slt $v0, $a1, $t0
		bnez $v0, fuera
		slt $v0, $a2, $t0 
		bnez $v0, fuera
					daddi $v1, $zero, 1       ;si paso todos los filtros devuelvo un 1 (esta en rango)
fuera:		jr $ra