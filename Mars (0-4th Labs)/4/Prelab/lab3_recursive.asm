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
			# save 'a' and the 'stack pointer' to the stack
			subi $sp, $sp, 8 # pull down the stack head/top 8 bytes lower
			sw $a1, 4($sp) # save 'a' to the -1st floor
        		sw $ra, 0($sp) # save 'stack pointer' to the -2nd floor
	
			# "if (a==b) return a" part
			slt $t0, $a2, $a1 # If a2<a1, which means if b<a, set the value of t0 register to 1
			beq $t0, 1, return_a # If t0==1, aka b<a, restore the old values of a and b from the stack
	
			# sum = a + add_function(int *sum, int a, int b)
			add $a0, $a0, $a1 # sum += a
			addi $a1, $a1, 1 # a = a+1
			jal add_function # return add_function(int *sum, int a, int b)
	
	 		# load the original value of the 'a' and stack pointer to re-save the return address
			lw $a1, 4($sp) 
			lw $ra, 0($sp)         
        		addi $sp, $sp, 8 # pull up the stack head/top 8 bytes upper

			add $v0, $0, $a0 # assign return value the sum value
			jr $ra # return sum
		
				# if (a == b) return a;
				return_a:
					add $v0, $0, $a1 # save the 'a' value to as the return value
					jr $ra # return a
