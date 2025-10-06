	@ debut ex 1
	
global _start
_start:
	
	mov r1,#48
	mov r2,#18
bcl:cmp r2,#0
	beq fin
	mov r3,r1
bc: cmp r3,r2
	blo ne
	sub r3,r3,r2
	b bc
ne:	mov r1,r2
	mov r2,r3
	b bcl
fin:mov r0,r1
	
	@ fin ex 1
	 
	@ debut ex 2

.global _start

_start:
    // Initialisation
    MOV     r1, #4        // Exemple : 130 = 10000010b
    // MOV     r1, #0xDE000000 // Autre test (activer cette ligne si besoin)

    MOV     r0, #0             // Compteur de bits à 1
    MOV     r2, #32            // Nombre de bits à traiter

count_loop:
    TST     r1, #1             // Tester le bit de poids faible
    ADDNE   r0, r0, #1         // Si le bit vaut 1, incrémenter r0

    LSR     r1, r1, #1         // Décaler r1 vers la droite
    SUBS    r2, r2, #1         // Décrémenter compteur de bits
    BNE     count_loop         // Reboucler si r2 != 0

    // r0 contient maintenant le nombre de bits à 1

	@ fin ex 2


	@ debut ex 3

.global _start
_start:
	
	mov r1,#66
	mov r0,#0
	mov r2,#0
bcl:mul r3,r2,r2
	cmp r3,r1
	beq esc
	bhi esp
	add r2,r2,#1
	b bcl
esc:mov r0,#1
	b esp
esp:

	@ fin ex 3

	@ ex 4

.global _start
_start:


	ldr r5,=#0xAABBCCDD
	
	and r0,r5,#0xFF // On compare le r5 avec 0xFF(car 0xFF en binaire  = 00000000 00000000 00000000 11111111)
	lsr r6,r5,#8   //On dÃ©cale d'un octet (donc de 8 bits)
	
	and r1,r6,#0xFF
	lsr r6,r5,#16
	
	and r2,r6,#0xFF
	lsr r6,r5,#24
	
	and r3,r6,#0xFF

	@fin ex4

	@ debut ex5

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
	

	@ fin ex5

