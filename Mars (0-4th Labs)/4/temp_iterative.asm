.data
.text
.globl main

	main:
    		addi $a0, $0, 5 # Example input, n=5

		# result = double_factorial(n)
        	jal double_factorial # Call the double factorial function
    		add $a0, $0, $v0 # saving the return value (v0) to the register a0, it holds sum value
    
    		# return 0, by assigning 10 to the return value (v0)
		exit:
   			addi $v0, $0, 10
    			syscall

		double_factorial:
    			addi $s0, $0, 1

			while:
    				# "While ( n <= 1 )", condition
    				sle $t1, $a0, 1 # If n <= 1, set the value of t0 register to 1
    				beq $t1, 1, return_result # If t0 == 1, which means if n <= 1, go to return_1 function

    				mul $s0, $s0, $a0 # result *= n
    				subi $a0, $a0, 2 # n -= 2
    				j while

				return_result:
					# Base case for double factorial, return the result value
    					add $v0, $0, $s0
    					jr $ra
