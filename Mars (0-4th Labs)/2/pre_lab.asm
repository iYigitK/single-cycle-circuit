.data
	array:   .word 3, -7, -4, 5, -6, 2, 1
	string:  .asciiz "The multiplication of the positive numbers in the array is: "
	
.text
	addi $t0, $0, 7 # this will store the size of the array, increase it or decrease it for different arrays. (n)
	addi $t1, $0, 1 # this will store the multiplication of the positive numbers to the current idex. (?)
	addi $s0, $0, 0 # this will store the current index. (i)
	la $a0, array # this will store the first number's adress in the array (&)
	
	loop:
		beq $s0, $t0, exit # if index is equal to the size of the array, exit the program
		lw $a1, 0($a0) # load the adress of the current element to the register of a1 
		
		slt $t2, $a1, $0 # if a1<0, which means if the current number is negative number, then t2==1
		beq $t2, 1, next # if t2==1, which means if the current number is negative number, go to the next number
		beq $a1, $0, next # if a1==0, which means if the current number is zero, go to the next number (zero is not a positive integer)

		mul $t1, $t1, $a1 # multiply the number ( mult*=array[i] in C language )

		next:
			addi $s0, $s0, 1
			addi $a0, $a0, 4
			
			j loop
			
			exit: nop
			
			# print the string
			addi $v0, $0, 4
			la $a0, string
			syscall
			
			# print the output integer
			addi $v0, $0, 1
			add $a0, $0, $t1
			syscall
			
			# end the program
			addi $v0, $0, 10
			syscall