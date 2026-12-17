.data
.text
.globl main
	
	main:
		addi $a0, $0, 2
		addi $a1, $0, 4
		jal alternating_sum
		
		add $a0, $v0, $0
		exit:
			addi $v0, $0, 1
			add $a0, $a0, $0
			syscall
			
			addi $v0, $0, 10
			syscall
		
		alternating_sum:
			addi $s0, $0, 0
			while:
				sle $t1, $a1, 0
    				beq $t1, 1, return
    				
    				add $t0, $a0, $0
    				mul $t0, $t0, $t0
    				
    				andi $t1, $a1, 1
				beq $t1, 1, odd
				j even
    				
    				odd:
					add $s0, $s0, $t0 # sum -= n^2
					j continue
				even:
					sub $s0, $s0, $t0 # sum += n^2
			 
    				continue:
    					addi $a0, $a0, 1
    					subi $a1, $a1, 1
    				
    					j while
    				
    				return:
					add $v0, $0, $s0
					jr $ra
    					