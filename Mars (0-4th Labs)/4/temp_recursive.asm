.data
.text
.globl main

	main:
		addi $a0, $0, 3
		addi $a1, $0, 3
		add $t0, $0, $a1
		jal alternating_sum
    	
		add $a0, $0, $v0
    
		exit:
    			addi $v0, $0, 10
    			syscall

		alternating_sum:
    			sle $t1, $a1, 0
    			beq $t1, 1, return_0
    
			add $s1, $0, $a0
			addi $a0, $a0, 1
			subi $a1, $a1, 1
    
			subi $sp, $sp, 8
			sw $s1, 4($sp)
			sw $ra, 0($sp)
		
			jal alternating_sum
    
			lw $s1, 4($sp)
			lw $ra, 0($sp)
			addi $sp, $sp, 8
			
			mul $s1, $s1, $s1 # n^2

			andi $t1, $t0, 1
			beq $t1, 1, odd
			j even
			
			odd:
				sub $v0, $v0, $s1 # sum -= n^2
				j continue
			even:
				add $v0, $v0, $s1 # sum += n^2
			 
			continue: 
				subi $t0, $t0, 1
				jr $ra
		
			return_0:
				addi $v0, $0, 0
				jr $ra

