.data
	arr1: .word 89,20,1,9,-152,25,56,98,-1,58,-63
	arr2: .space 44 # change this for the different sizes of the array (number_of_numbers)*(integer_size)
	
.text
	add $s1, $0, $0 # arr1's index value
	add $s2, $0, $0 # arr2's index value
	
	la $t1, arr1 # arr1's address value
	la $t2, arr2 # arr2's address value
	
	addi $t0, $0, 11 # number of numbers in the arr1, change this for the different sizes of the array, as well as .space value for arr2
	
	loop:
		beq $s1, $t0, exit # if: arr1's index value == number of numbers in arr1, then exit
		lw $a0, 0($t1) # load the current number in arr1
		jal test # jump and link to the test function
		
		bne $t9, $0, is_negative # check if the number is negative
		
		j continue # if the number is positive, pass the condition and jump to the continue
		
		is_negative:
    
			sw $a0, 0($t2) # save the current number to the arr2
			# increment necessary values
			addi $s2, $s2, 1
			addi $t2, $t2, 4
			
			continue:
				# increment necessary values
				addi $s1, $s1, 1
				addi $t1, $t1, 4
				
				j loop # return back to the loop
				
				exit:
					# exit the program
					addi $v0, $0, 10
					syscall	
					
					test:
						sra $t9, $a0, 31 # move the MSB into t9 register
						jr $ra # return back
