.data
	string_1: .asciiz "Please enter x value to solve 7x^2 + 19x + 11,\n"
	string_2: .asciiz "\nSolution is:\n"

.text
	li $v0, 4 # print the string 1
	la $a0, string_1
	syscall
	
	li $v0, 5 # take an input from the user (x)
	syscall
	add $a0, $0, $v0
	
	add $t0, $0, $a0 # move the input value user entered to $t0 register, we will use it :)
	
	addi $t5, $0, 11 # +11
	mul $t4, $t0, 19 # +19x
	mul $t3, $t0, $t0 # x^2
	mul $t2, $t3, 7 # 7x^2
	
	add $t1, $t2, $t4 # 7x^2 + 19x
	add $t1, $t1, $t5 # 7x^2 + 19x + 11
	
	li $v0, 4 # print the string 2
	la $a0, string_2
	syscall
	
	li $v0, 1 # print the output (result)
	add $a0, $0, $t1
	syscall
