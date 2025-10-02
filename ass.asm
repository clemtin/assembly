
	@ ex1 
.global _start
_start:
	
		
	a: .byte 22
	b: .byte 12
	op: .byte '+'
	.align
	res: .fill 1,4
	
	ldr r0, =a
	ldrb r1, [r0]
	
	ldr r0, =b
	ldrb r2, [r0]
	
	ldr r0, =op
	ldrb r3, [r0]
	
	cmp r3,#'+'
	beq addi
	
	cmp r3,#'*'
	beq multi
	
	cmp r3,#'-'
	beq soust
	
addi:
	add r0,r1,r2
	b fin


multi:
	mul r0,r1,r2
	b fin

soust:
	sub r0,r1,r2
	b fin

fin:
	ldr r4, =res
	str r0, [r4]
	

@ fin ex1

