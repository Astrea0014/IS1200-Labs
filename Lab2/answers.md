# Assignment 2

A function that does not return a value almost always have side effects, meaning the do something that
is not just purely calculating a result. Such a function is for example printf that prints to the console,
which has nothing to do with actually returning a value. A counter opposite example would be something like
sqrt which in turn only calculates a value, and has no side effects, meaning that the same input
produces the same deterministic result.

I implement the side effect by keeping track of the number of times the function has been called in a
global variable (variable with static lifetime), and depending on how many times the function is called,
I print the newline character in order to display the numbers in the columns described in the assignment.
As for the actual printing, I use printf which is a function with its own side effect, namely printing to the
standard output stream.

# Assignment 3

The biggest step in the algorith is checking whether a number is set to be a prime or not,
as well as marking all multiples of that number as non-primes.
We accomplished this by allocating an array called arr as instructed which stores the state of each
number, and keeps track which numbers are checked off. The numbers are represented as the index of the
state values, hence in this case two bytes are wasted as index 0 and 1 are unnecessary, but this was
preferred to having to do math with the indexes.

The check algorithm checks whether the number is already marked. If it is, continue, if it is not, run the following loop.
The following loop checks off every multiple of the number i, up until it reaches n. This is implemented by setting
the loop condition to `i * j <= n`.

The last major step is printing the values, in which case the array is iterated through and all values where check is 0 are
printed.