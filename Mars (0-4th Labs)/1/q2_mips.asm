.data
	string_1: .asciiz "Please enter a decimal number,\n"
	string_2: .asciiz "\n2's complement form of the decimal number is,\n"
	
.text
	li $v0, 4 # print the string 1
	la $a0, string_1
	syscall
	
	li $v0, 5 # take an input from the user (decimal number)
	syscall
	add $a0, $0, $v0
	
	add $t0, $0, $a0 # move the input value user entered to $t0 register, we will use it :)
	li $t1, -1 # we will store -1 in $t1 register, we will use it to xor the $t0
	# note, since 2's complement form is negative form of the number, we will use -1 for it.
	
	xor $t0, $t0, $t1 # xor $t0 and $t1
	addi $t0, $t0, 1 # add 1 to $t0 (2's complemented $t0)
	
	li $v0, 4 # print the string 2
	la $a0, string_2
	syscall
	
	li $v0, 1 # print the output (result, negative variant of the input value, as decimal number)
	add $a0, $0, $t0
	syscall