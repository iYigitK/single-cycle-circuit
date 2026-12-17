.data
.text
.globl main

	main:
		addi $a0, $0, 3
		addi $a1, $0, 3
		add $s0, $0, $0
		jal alternating_sum
    	
		add $a0, $0, $v0
    
		exit:
			addi $v0, $0, 1
			add $a0, $a0, $0
			syscall
			
    			addi $v0, $0, 10
    			syscall

		alternating_sum:
    			sle $t0, $a1, 0
    			beq $t0, 1, return_0

			subi $sp, $sp, 8
			sw $a0, 4($sp)
			sw $ra, 0($sp)
		
			addi $a0, $a0, 1
			subi $a1, $a1, 1
		
			jal alternating_sum
			    
			lw $a0, 4($sp)
			lw $ra, 0($sp)
			addi $sp, $sp, 8
			
			mul $a0, $a0, $a0 # n^2

			andi $t0, $s0, 1
			beq $t0, 1, even
			j odd
			
			odd:
				sub $v0, $v0, $a0 # sum -= n^2
				j continue
			even:
				add $v0, $v0, $a0 # sum += n^2
			 
			continue: 
				addi $s0, $s0, 1
				jr $ra
		
			return_0:
				addi $v0, $0, 0
				jr $ra
