.data
.text
.globl main

	main:
		addi $a0, $0, 0 # int sum = 0 (not optional, we should assign it before using it)
		addi $a1, $0, 7 # int a = 7
		addi $a2, $0, 15 # int b = 15
		
		# sum = add_function(sum,a,b)
		jal add_function # calling add_function
		add $a0, $0, $v0 # saving the return value (v0) to the register a0, it holds sum value
		
		# return 0, by assigning 10 to the return value (v0)
		exit:
			addi $v0, $zero, 10    	
			syscall
		
		# add_function
		add_function:
	
			while:
				slt $t0, $a2, $a1 # If a2 < a1, which means if b < a, set the value of t0 register to 1
				beq $t0, 1, return_sum # If t0 == 1, aka b < a, restore the old values of a and b from the stack
				
				add $a0, $a0, $a1 # sum = sum + a
				addi $a1, $a1, 1 # a = a+1
				
				j while # continuation to the loop
			
			return_sum:
				add $v0, $0, $a0 # save the 'a' value to as the return value
				jr $ra # return a
		
