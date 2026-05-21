.data
	msg1: .asciiz "\nInsira um numero natural maior que 2 e menor que 35 (valores fora do intervalo serao desconsiderados): "
	msg2: .asciiz "\nValor invalido."
	msg3: .asciiz "\n"
.text
main:
	# Coleta dos dados
	# Numero natural maior que 2 e menor que 35
	li $v0 4
	la $a0 msg1
	syscall
	
	li $v0 5
	syscall
	add $t0, $v0, 0
	
	# Verificar se o numero esta no intervalo
	ble $t0, 2, invalido
	bge $t0, 35, invalido
	j regular
	
	# Caso esteja fora do intervalo
	invalido:
		li $v0 4
		la $a0 msg2
		syscall
		j main
	
	# Caso esteja dentro do intervalo
	regular:
		add $t1, $t1, 1 # Primeiro termo de Fibonacci
		add $t2, $t2, 1 # Segundo termo de Fibonacci
		add $t3, $t3, 2 # Inicializando o contador
		
		fib:
			add $t3, $t3, 1 # Incremento do contador
			
			# Incremento dos termos de Fibonacci
			add $t2, $t2, $t1 # Penultimo termo
			sub $t1, $t2, $t1 # Ultimo termo
			
			# Subtraçao dos termos e verificaçao
			sub $t4, $t2, $t1
			
			rem $t5, $t4, 2
			
			beq $t5, 0, se
			j fimse
			
			se:
				li $v0 1
				add $a0, $t4, 0
				syscall
				
				li $v0 4
				la $a0 msg3
				syscall
			fimse:
		blt $t3, $t0, fib
