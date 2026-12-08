  # hexmain.S
  # Written 2015-09-04 by F Lundevall
  # Copyright abandonded - this file is in the public domain.

	.text
	# Declare hexasc global too so it can be called from another file
	# (e.g. timetemplate.S, or the auto-grader's test harness).
	.globl hex2asc, hexasc

hex2asc:
	li	a0, 15		# test number (from 0 to 15)
	
	addi    sp,sp,-4
	sw      ra,0(sp)
	
	jal	hexasc		# call hexasc
	
	li	a7, 11	# write a0 to stdout
	ecall

	lw      ra,0(sp)
	addi    sp,sp,4
	jr      ra	

  # You can write your own code for hexasc here
  #
hexasc:
    andi    a0, a0, 0x0F    # Make sure only the four least significant bits can be set.

    li      t0, 0x09        # Load the highest possible decimal digit.
    ble     a0, t0, number  # Branch to 'number' if the input is less than or equal to 9.

    addi    a0, a0, -0x0A   # Since we know it is a value greater than 9, subtract 0x0A and we get an offset.
    addi    a0, a0,  0x41   # Then append 0x41 (e.g. the ASCII value for 'A') to the offset and get the resulting hexadecimal.
                            # This works since ASCII defines the capital letters in sequence, where 0x41 is A, 0x42 is B and so on.

    jr      ra

number:
    addi    a0, a0, 0x30    # Same principle applies here for the digits, but here no subtraction needs to happen.

    jr      ra