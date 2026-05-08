.data
	#fazer um algoritimo que receba um numero máximo (1 < numero < 10.000) e, caso não seja, deve ser novamente solicitado
	#e mostre todos os numeros não primos de 1 até o valor digitado
	msg1: .asciiz "\nDigite um número: "
	msg2: .asciiz "\n"
	msg3: .asciiz "\nOs números não primos de 1 até o valor digitado são:\n"
.text
verifica:
	li $v0, 4
	la $a0, msg1
	syscall
	li $v0, 5
	syscall 
	add $t0, $v0, 0
	
	bge $t0, 10000, verifica
	ble $t0, 1, verifica
	
	add $t2, $zero, 1
	add $t1, $zero, 1
	
	li $v0, 4
	la $a0, msg3
	syscall 
	
	li $v0, 1
	la $a0, ($t1)
	syscall 
	li $v0, 4
	la $a0, msg2
	syscall 
	
	#$t0 = numero digitado
	#$t1 = 1
	#$t2 = n
	#$t3 = i
	
primos:
	bge $t2, $t0, final
	add $t2, $t2, 1
	
	move $t3, $t1
	
descobre_primos:
	move $t4, $zero
	add $t3, $t3, 1
	bge $t3, $t2, primos
	
	rem $t4, $t2, $t3
	bne $t4, 0, descobre_primos
	
mostra_primos: 
	li $v0, 1
	la $a0, ($t2)
	syscall 
	li $v0, 4
	la $a0, msg2
	syscall 
	
	j primos
final:
