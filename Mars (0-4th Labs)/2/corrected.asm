.data
	array: .word 34, 67, 23, 89, 12, 56, 90, 45, 24
	size: .word 10
.text
.globl main

	main:
		lw $s0, size # size
		la $s1, array # address
		
		lw $t1, 0($s1) # 1st largest
		lw $t2, 0($s1) # 2nd largest
		lw $t3, 0($s1) # 3rd largest
		 
		addi $t0, $0, 0 # i
		for:
			slt $t9, $t0, $s0 # i<size
			beq $t9, $0, exit
			
			lw $s2, 0($s1) # current = array[i];
			
			slt $t8, $t1, $s2 # if (current > largest)
			beq $t8, 1, first
			
			slt $t8, $t2, $s2 # if (current > second_largest)
			sne $t7, $t1, $s2 # if (current != largest) 
			and $t6, $t7, $t8 # if (current > second_largest && current != largest)
			beq $t6, 1, second
			
			slt $t8, $t1, $s2 # if (current > third_largest)
			sne $t7, $t2, $s2 # if (current != second_largest)
			sne $t6, $t1, $s2 # if (current != largest)
		
			and $t5, $t6, $t7 # if (current != largest && current != second_largest)
			and $t5, $t5, $t8 # if (current != largest && current != second_largest && current > third_largest)
			beq $t5, 1, third
			j continue
			
			first:
				add $t3, $t2, $0
				add $t2, $t1, $0
				add $t1, $s2, $0
				#lw $t1, 0($s2) # 1st largest 
				j continue
				
			second:
				add $t3, $t2, $0
				add $t2, $s2, $0
				#lw $t2, 0($s2) # 2nd largest
				j continue
				
			third:
				add $t3, $s2, $0
				#lw $t3, 0($s2) # 3rd largest
			
			continue:
				addi $t0, $t0, 1
				addi $s1, $s1, 4
 
				j for
				
				exit:
					addi $v0, $0, 1
					add $a0, $0, $t3
					syscall
					
					addi $v0, $0, 10
					syscall
			