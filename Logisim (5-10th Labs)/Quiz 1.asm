# Yi?it Kay, 22070001015, so I am doing 5th assignment (group B)
.data
	array: .word 8, -4, 5, -3, 6, -12
 
.text
.globl main
 
 	main:
 		la $t0, array # array address
 		addi $t1, $0, 6 # size
 		addi $s0, $s0, 0 # index of array
 		
 		jal general # jump and link to the general function
 		
 		exit:
 			addi $v0, $0, 10
 			syscall
 		
 		general:
 			beq $s0, $t1, exit # if index == size, exit
 			addi $t4, $0, 0 # reset the operator (t4 is used for choosing which update it will make, t4=1 for both, t4=2 for negative, t4=3 for odd)
 			lw $a1, 0($t0) # load the array address
 			
 			# check negativity
 			slt $t2, $a1, $0
 			beq $t2, 1, negative
 			
 			# check oddity
 			andi $t3, $a1, 1
 			beq $t3, 1, odd
 			j continue
 			
 			negative:
 				# first, check if the negative number is odd as well
 				andi $t3, $a1, 1 # if the number is negative
 				and $t4, $t3, $t2 # and both conditions, so we will see if the number is both odd and negative
 				beq $t4, 1, update_function # jump to the update function, since the number is both odd and negative
 				
 				addi $t4, $0, 2 # the number is only negative!
 				
 				jal update_function
 				j continue
 				
 			odd:
 				# second, only check for odd number
 				addi $t4, $0, 3  # the number is only odd!
 				jal update_function
 			
 			continue:
 				# do necessary incrementations and jump back to the loop
 				addi $s0, $s0, 1
 				add $t0, $t0, 4
 				j general
 			
 			
 			update_function:
 			 	beq $t4, 1, both # negative and odd
 				beq $t4, 2, multiply_with_5 # negative
 				beq $t4, 3, shift_left_2_times # odd
 				
 				multiply_with_5: # negative
 					mul $v0, $a1, 5 # multiply with 5
					sw $v0, 0($t0) # save value to the current address

 					jr $ra
 					
 				shift_left_2_times: # odd
 					sll $v0, $a1, 2 # shift left logic by 2 times
					sw $v0, 0($t0) # save value to the current address
					
 					jr $ra
 					
 				both:
 					mul $v0, $a1, 5 # first, multiply with 5
 					sll $v0, $v0, 2 # second, shift left logic by 2 times
 					sw $v0, 0($t0) # save value to the current address
 					
 					jr $ra # return back to the return address
 			
 			
 		
 		
 		