# Assignment 1

Only the immediate value on the add instruction had to be changed, as the add instruction was responsible for advancing the
enncoded value X steps at a time. Changing the immediate from 0x01 to 0x03, also known as the delta in encoded value for '3' and '0'
produces the desired result.

# Assignment 2

Since we mask a0 by doing an and with the binary value 0000 1111, we effectively filter out and only use the four least significant bits.
This means that 17, or 0001 0001 in binary gets truncated to 0001, or simply 1 as consequence of the bitwise and operation.
Hence, the output value will be 0x31, or otherwise known as the ASCII encoded character for 1.

Any input value 0-9 causes the routine to branch.

# Assignment 3

We save a0 through a3 as well as ra. The reason is that the routine takes input through a0 and a1, and we use a2 and a3 for
different values, and ra is overwritten by the jump-and-link instruction so it needs to be saved in order to have proper
return behavior.

The temporary registers, specifically t0 is not saved, as it is in our case only used to store values where an immediate value is
too large for an immediate version of an instruction.

Every digit is handled by the same code, as it is written as a loop.

# Assignment 4

Only the initial branch instruction, representing the while loop statement will run.
This is more or less accurate to the psuedocode, the only exception being the declaration of i, which does not really have a
good assembly equivalent.

For a negative number it completely depends on how the instruction interprets signed integers.
If the instruction interprets it as a signed integer, then the same behavior will be observed.
If the instruction interprets it as an unsigned integer, then the loop will run for a very very long time.

# Assignment 5

The effect of the directive is that it allows the labels to be observed globally, as opposed to only locally
within the same file. This is necessary because the provided runtime, as well as labmain reference symbols that are
defined within other files. Without this directive, the compiler/linker would fail to associate a label with its corresponding code.