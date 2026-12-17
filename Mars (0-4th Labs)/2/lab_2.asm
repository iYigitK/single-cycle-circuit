.data
	array: .word 34, 67, 23, 89, 12, 56, 90, 45, 23
	string: .asciiz "Third largest element in the array is: "

.text
	main:
	addi $s1, $zero, 9 # size of the array
   	add $s0, $zero, 0 # index i = 0

   	la $a1, array # a1 = pointer to array
    	lw $a2, 0($a1) # a2 = first number of the array (loads the first number)

   	# Initialize largest, second largest, third largest
  	add $t1, $zero, $a2 # largest
   	add $t2, $zero, $a2 # second largest
   	add $t3, $zero, $a2 # third largest

	loop:
    		beq $s0, $s1, exit # if index == size, exit the loop
    		lw $a2, 0($a1) # load the current element into a2

    		# Compare and update largest, second largest, third largest
   		beq $a2, $t1, skip # skip if "largest == current"

    		slt $t7, $a2, $t1
    		beq $t7, 1, check_second

    		# New largest found
    		add $t3, $zero, $t2 # Update third largest to second largest
    		add $t2, $zero, $t1 # Update second largest to largest
    		add $t1, $zero, $a2 # Update largest to current
    		j skip

		# second if 
		check_second:
    			beq $a2, $t2, skip # skip if "second largest == current"
    
    			slt $t7, $a2, $t2 # if arr[i] < second largest, skip
    			beq $t7, 1, check_third # skip to the third if

    			# New second largest is found
    			add $t3, $zero, $t2 # Update third largest to second largest
   			add $t2, $zero, $a2 # Update second largest to current
    			j skip

			# third if
			check_third:
    				beq $a2, $t3, skip # skip if arr[i] == third largest
    
    				slt $t7, $a2, $t3 # if arr[i] < third largest, skip
    				beq $t7, 1, skip # skip

    				# New third largest found
    				add $t3, $zero, $a2 # Update third largest to current

				skip:
    					addi $a1, $a1, 4 # Move to next array element
    					addi $s0, $s0, 1 # Increment index
    					j loop

					exit:
    						# t1 = largest, t2 = second largest, t3 = third largest; as I said earlier
    						# The third largest is now in $t3
    						addi $v0, $zero, 4
    						la $a0, string
    						syscall
    	
    						addi $v0, $zero, 1
    						add $a0, $zero, $t3	
    						syscall
	
    						# Exit the program
    						addi $v0, $zero, 10
    						syscall