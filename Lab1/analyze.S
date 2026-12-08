# analyze.S
# Written 2015 by F Lundevall
# Ported 2024/07 by W Szczerek (from MIPS to RISC-V)
# Copyright abandonded - this file is in the public domain.

	.text
	.globl analyze
analyze:
	li	s0, 0x30
loop:
	mv	a0, s0				# copy from s0 to a0
	
	li	a7, 11				# environment call with a7 = 11 will print out
	ecall					# one byte from a0 to the Run I/O window

    # This line had to be changed, namely the immediate value from 0x01 to 0x03.
    # The reason for this is a consequence of how characters are encoded.

    # The the load-immediate instruction above loads the value 0x30 into s0. 0x30 namely represents the character '0' in the
    # ASCII character encoding. The constant in the add-immediate call will therefore advance the currently stored character
    # by a single character each time it is called, hence the constant 0x01. If this constant is changed to 0x03 instead
    # (e.g. the delta between encoded value for '3' and '0' in the sample output) the program will increment three characters
    # each iteration of the loop, and produce the sampled output.
	
    addi	s0, s0, 0x03	# what happens if the constant is changed?
	
	li	t0, 0x5A	
	ble	s0, t0, loop
    	jr 	ra					
