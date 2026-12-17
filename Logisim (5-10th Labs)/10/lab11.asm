.data
.text
.globl main

main:
	# addi $t9, $zero, 0x10010000 # Memory start point
	# addi $sp, $zero, 0x10020000 # Stack pointer
	
	lui $t9, 0x1001
	lui $sp, 0x1002
	addi $t1, $zero, 67 # Hex: 0x0043	
	addi $t2, $zero, 26 # Hex: 0x001A
		
	add $t3, $t2, $t1
	xor $t4, $t2, $t1
	or $t5, $t2, $t1
	
	and $t6, $t2, $t1
	add $t7, $zero, $t1
	
	do_while:
		sw $t7, 0($sp)
    		subi $sp, $sp, 4
    		sub $t7, $t7, $t2
    		
    		slt $t8, $zero, $t7
    		beq $t8, $zero, end_while
    		j do_while
    		
    		end_while:
    		
    			sw $zero, 0($t9)
    			sw $t1, 4($t9)
    			sw $t2, 8($t9)
    			sw $t3, 12($t9)
    			
    			sw $t4, 16($t9)
			sw $t5, 20($t9)
    			sw $t6, 24($t9)
    			sw $t7, 28($t9)
