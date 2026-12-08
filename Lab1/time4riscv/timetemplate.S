# timetemplate.S
# Written 2015 by F Lundevall
# Ported 2024/06 by W Szczerek (from MIPS to RISC-V)
# Copyright abandonded - this file is in the public domain.

#############################################################
# PUSH / POP macros.                                        #
#                                                           #
# RARS and the GNU assembler (used for the DTEK-V board)    #
# use slightly different macro syntax. The file ships with  #
# the RARS-style block active, because Assignments 1-4 are  #
# done in RARS. When you port to the board in Assignment 5, #
# comment out the RARS block below and uncomment the DTEK   #
# block beneath it.                                         #
#############################################################
###################
# Macros for RARS #
###################
#.macro	PUSH (%reg)
#	addi	sp,sp,-4
#	sw	%reg,0(sp)
#.end_macro
#
#.macro	POP (%reg)
#	lw	%reg,0(sp)
#	addi	sp,sp,4
#.end_macro
###################
# Macros for DTEK #
###################
.macro	PUSH reg
	addi sp,sp,-4
	sw \reg,0(sp)
.endm

.macro	POP reg
	lw	\reg,0(sp)
	addi	sp,sp,4
.endm
#############################################################

	.data
	.align 2
mytime:	.word 	0x5957
timstr:	.asciz 	"text more text lots of text\0"
	.text
	# delay is declared global so the auto-grader's test harness (which
	# calls delay directly from a small labmain.S) can resolve the symbol.
	.globl timetemplate, tick, time2string, delay

# Function for displaying a string with a newline at the end	
display_string:	
	li a7,4
	ecall
	li a0, 10
	li a7,11
	ecall
	jr ra
	
timetemplate:
	la	a0, timstr
	jal     display_string
	
	# wait a little
	li	a0, 2		# ms
	jal	delay
	
	# call tick
	la 	a0, mytime
	jal	tick
	
	# call your function time2string
	la	a0, timstr
	la	t0, mytime
	lw	a1, 0(t0)
	jal	time2string
	
	# go back and do it all again
	j	timetemplate

	
# tick: update time pointed to by $a0
tick:	lw	t0, 0(a0)	# get time
	addi	t0, t0, 1	# increase
	andi	t1, t0, 0xf	# check lowest digit
	sltiu	t2, t1, 0xa	# if digit < a, okay
	bnez	t2, tiend
	addi	t0, t0, 0x6	# adjust lowest digit
	
	andi	t1, t0, 0xf0	# check next digit
	sltiu	t2, t1, 0x60	# if digit < 6, okay
	bnez	t2, tiend
	addi	t0, t0, 0xa0	# adjust digit
	
	li	t3, 0xF
	slli	t3, t3, 0x8
	and	t1, t0, t3	# check minute digit
	addi	t3, x0, 0xA
	slli	t3, t3, 0x8
	slt	t2, t1, t3	# if digit < a, okay
	bnez	t2, tiend
	addi	t0, t0, 0x600	# adjust digit - this one's okay, it's lower than 0x7FF 
	
	li	t3, 0xF
	slli	t3, t3, 0xC
	and	t1, t0, t3	# check last digit
	addi	t3, x0, 0x6
	slli	t3, t3, 0xC
	slt	t2, t1, t3	# if digit < 6, okay
	bnez	t2, tiend
	
	li	t3, 0xA
	slli	t3, t3, 0xC
	add	t0, t0, t3	# adjust last digit
tiend:	sw	t0,0(a0)	# save updated result
	jr	ra		# return

#########################################################
# Place for your functions: time2string, hexasc, delay. #
#########################################################
hexasc:
    andi    a0, a0, 0x0F

    li      t0, 0x09
    ble     a0, t0, number

    addi    a0, a0, -0x0A
    addi    a0, a0,  0x41

    jr      ra

number:
    addi    a0, a0, 0x30

    jr      ra

delay:
    li      t0, 0
    ble     a0, t0, delayend    # If the input a0 is less than or equal to zero, end the delay.

    addi    a0, a0, -0x01       # Otherwise decrement a0/ms by 1.

    li      t0, 5000000         # Prepare to enter for loop.
    li      t1, 0

delayloop:
    beq     t0, t1, delay       # If t0 and t1 are equal, the condition is no longer true,
                                # so jump back to start of while loop.
    
    # Do nothing.
    
    addi    t1, t1, 0x01        # Increment t1/i by 1.
    j       delayloop           # Reiterate the loop.

delayend:
    jr      ra                  # Return.

time2string:
    PUSH ra                 # Since jal is used to call hexasc, the return address needs to be saved.

    li      t0, 0xFFFF      # Consequence of andi only accepting 12 bit signed inputs.
    and     a1, a1, t0      # Mask to only allow the 16 least significant bits.
    li      a2, 0xF000      # Load the initial mask constant.
    li      a3, 0x0C        # Load the initial shift constant.

t2sloop:
    and     t0, a1, a2      # Mask the NBCD coded digits to only get the wanted bits.
    srl     t0, t0, a3      # Shift the bits right by a3 in order to fit in the expected hex2asc 4-LSB requirement.

    PUSH    a0              # Push a0 / output pointer
    PUSH    a1              # Push a1 / NBCD-coded digits
    PUSH    a2              # Push a2 / mask operand
    PUSH    a3              # Push a3 / shift operand

    mv      a0, t0          # Prepare to jump to hexasc.
    jal     hexasc          # Jump to hexasc and link.
    mv      t0, a0          # Store result in t0.

    POP     a3
    POP     a2
    POP     a1
    POP     a0

    sb      t0, 0(a0)       # Store the result in the memory pointed to by a0.
    addi    a0, a0,  0x01   # Add one to the pointer for next operation in order to store the value in the right location.
    srli    a2, a2,  0x04   # Shift the mask to target the next four bits.
    addi    a3, a3, -0x04   # Subtract four from the shift value in order to correctly shift the next masked bits.

    li      t0, 0xF0
    beq     a2, t0, t2scolon    # If the next character to write has the mask 0xF0, a colon is to be inserted preceding it.

    li      t0, 0x00
    bne     a2, t0, t2sloop     # If the mask is 0x00, it means that all bits have been processed.
                                # Thus we branch to t2sloop if the mask is non-zero.

    sb      t0, 0(a0)           # If a2 == t0 == 0x00, then all bits have been processed, and thus
                                # we write the null terminator.

    POP     ra                  # Restore return address.
    jr      ra                  # Return / exit routine.

t2scolon:
    li      t0, 0x3A        # ASCII colon character.
    sb      t0, 0(a0)       # Store it through the pointer in a0.
    addi    a0, a0, 0x01    # --||--

    j       t2sloop         # As the routine has prepared for another iteration, simply start that next iteration.
