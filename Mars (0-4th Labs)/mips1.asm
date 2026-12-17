.data:
	string: .asciiz "Hello, World!"
	size: .word 13
.text:	
	.globl start
	
	start:
	la $t0, string
	la $s1, size
	addi $s0, $zero, 0
	
	for:	
		lb $t1, 0($t0)
		
		move $a0, $t1
		addi $v0, $zero, 11
		syscall
		
		addi $t0, $t0, 1
		addi $s0, $s0, 1
		
		bne $s0, $s1, for
		
		exit:
			addi $v0, $zero, 10
			syscall