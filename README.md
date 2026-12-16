# Report

##### **A. Project Overview**



1. **Description:** In this assignment, I developed a small x86-64 assembly program Numeric Data Inspector that demonstrates how different data types are stored in memory and how arithmetic operations are performed using processor registers.

2\. **Purpose of the Numeric Data Inspector:** to see how numbers of different sizes are stored in memory, moved into registers, and used in basic math.

3\. **Summary of the implemented functionality:** In the program, I declared data and constants, loaded values into registers, saved values into memory, ran addition, subtraction, multiplication, division, and signed addition, and checked the results in the debugger.



##### **B. Environment and Program Structure**

1. **Development environment:** I wrote and tested the code in SASM on Windows using x64 NASM.
2. **Main NASM program sections:**
'.data' — where I put starting values and constants ('equ').
'.bss' — where I reserved space ('resq') for saved values and calculation results.
'.text' and 'main:' — where the code runs, starting at `main` entry point. SASM also adds 'mov rbp, rsp' for debugging.
3. **Role of registers and memory:** Memory holds data in '.data' and '.bss', while registers are fast places inside the CPU where values are moved and calculated.



##### **C. Data Representation**

1. **Data types and their sizes:**

'db' — 1 byte 

'dw' — 2 bytes 

'dd' — 4 bytes 

'dq' — 8 bytes 

'resq' — reserves space of 8 bytes per item in '.bss'.



A variable in .data or .bss uses space in memory and its value can change during execution. A constant with equ is just a name for a fixed value during assembly, not a memory variable.



2\. **Binary and Hexadecimal Values**

\#byte\_value (0x2A) — decimal 42, binary 00101010 

\#word\_value (0x1234) — decimal 4660, binary 0001001000110100

\#dword\_value (0x12345678) — decimal 305419896, binary 00010010001101000101011001111000

\#qword\_value (0x1122334455667788) — 64-bit hex value (in memory stored little-endian as 88 77 66 55 44 33 22 11)

\#first\_number (125) — hex 0x7D, binary 01111101

\#second\_number (8) — hex 0x08, binary 00001000

\#signed\_number (-37) — signed 64-bit integer (two's complement)

\#MULTIPLIER (3) — hex 0x03, binary 00000011



3\. **Signed integer**

Negative numbers like -37 are stored in memory using two's complement because memory does not store a minus sign directly. When the program calculated -37 + 8, the result was -29



4\. **Little-Endian for 'qword\_value'**

On x86-64, multi-byte numbers are stored in little-endian order, so the smallest byte comes first in memory. For example, if 'qword\_value' is '0x1122334455667788', the bytes in memory go '88 77 66 55 44 33 22 11'.



##### **D. Implementation and Results**

1. **Moving Data**

\#'movzx' — copies a smaller value (like a byte or word) into a bigger register and fills the extra bits with zeros.

\#'mov' — copies values between registers and memory.

**2. Arithmetic instructions**

\#'add' — adds two numbers ('125 + 8' and '-37 + 8').

\#'sub' — subtracts the second number from the first ('125 - 8').

\#'imul' — multiplies numbers ('125 \* 8').

\#'div' — divides unsigned numbers ('125 / 8'). I cleared 'rdx' with 'xor rdx, rdx' first, and got the quotient in 'rax' and the remainder in 'rdx'.

**3. Expected and actual results**

| **Operation** | **Expected** | **Actual** |

| --- | --- | --- |

| **Addition** (`125 + 8`) | 133 | 133 |

| **Subtraction** (`125 - 8`) | 117 | 117 |

| **Multiplication** (`125 \* 8`) | 1000 | 1000 |

| **Division** (`125 / 8`) | Quotient: 15, Remainder: 5 | Quotient: 15, Remainder: 5 |

| **Signed addition** (`-37 + 8`) | -29 | -29 |

**4.Screenshots**
Register values: https://github.com/Assiya999/assignment1-numeric-inspector/blob/main/docs/screenshots/photo_2026-12-16_17-36-15.jpg
https://github.com/Assiya999/assignment1-numeric-inspector/blob/main/docs/screenshots/photo_2026-12-16_17-36-20.jpg

Memory values: https://github.com/Assiya999/assignment1-numeric-inspector/blob/main/docs/screenshots/photo_2026-12-16_17-35-53.jpg
https://github.com/Assiya999/assignment1-numeric-inspector/blob/main/docs/screenshots/photo_2026-12-16_17-36-08.jpg


##### **E. Instructions to Assemble and Run**

1\. Open SASM and make sure it is set to \*\*x64\*\*.

2\. Open the '.asm' file ([src/numeric_inspector.asm](https://github.com/Assiya999/assignment1-numeric-inspector/blob/main/src/numeric_inspector.asm)).

3\. Put a breakpoint (for example on 'ret').

4\. Press 'F5' to start debugging.

5\. Open \*\*Registers\*\* and \*\*Memory\*\*, type the variable names in the memory window, and check the values.



##### **F. Reflection**

Doing this assignment helped me see what happens at a low level when code runs. In assembly you have to pay attention to exact sizes (`db`, `dw`, `dd`, `dq`), where data is stored, and which register is used for each step, like `rax` and `rdx` in division.

Instructions tell the CPU what action to perform, memory stores data, and registers inside the processor act as small, fast spaces that hold values during work and help move data since memory-to-memory transfers cannot be done directly.



At first it was confusing to use the SASM debugger and find where to type variable names in the memory window, because nothing prints out on its own. Compared to high-level languages where a lot of things happen automatically, assembly takes more care with every small detail, even for simple math, but it makes how the computer works much clearer.





##### **3) Data Representation Analysis**



**1. What is the difference between binary, decimal, and hexadecimal number systems?**

**Binary** (base 2) uses only 0 and 1. It is closest to how hardware works

**Decimal** (base 10) uses digits 0–9 and is the everyday system people use for normal counting.

**Hexadecimal** (base 16) uses 0–9 and letters A–F (A is 10 up to F as 15).2. Convert 42 from decimal to binary and hexadecimal.



**2. Convert 42 from decimal to binary and hexadecimal**

Decimal: 42

Binary: 00101010

Hexadecimal: 0x2A



**3. How many bits are contained in a byte, word, doubleword, and quadword?**

Byte: 8 bits

Word: 16 bits 

Doubleword (dword): 32 bits 

Quadword (qword): 64 bits



**4. What is the difference between signed and unsigned integers?**

**Unsigned integers** only represent zero and positive values

**Signed integers** can represent both positive and negative numbers, which reduces the maximum positive value for the same bit width because part of the representation handles the sign.



**5. How is a negative integer represented using two's complement?**

To represent a negative number in two's complement, you take the positive binary value, flip all the bits (0 to 1 and 1 to 0), and add 1.



**6. Why does x86-64 use little-endian byte ordering?**

In **little-endian order**, the least significant byte is stored at the lowest memory address and the most significant byte at the highest address. For **qword\_value** (0x1122334455667788), the bytes in memory are ordered as 88 77 66 55 44 33 22 11.



**7. Explain the difference between a CPU register and a memory location.**

**A CPU register** is a tiny, very fast storage spot directly inside the processor used for active data movement and calculations.

**A memory location** is an address in main memory (such as in .data or .bss), which holds much more data but is slower to access than a register.



**8. What happens when a value is loaded into a 64-bit register using MOVZX?**

**MOVZX** (move with zero-extension) copies a smaller value (such as a byte or word) into the lower bits of a larger register and fills the remaining upper bits up to 64 bits with 0s



**9. What is the difference between MOV and MOVZX?**

**'movzx'** — copies a smaller value (like a byte or word) into a bigger register and fills the extra bits with zeros.

**'mov'** — copies values between registers and memory.



**10. What is the role of the instruction pointer and general-purpose registers in program**

**execution?**

**The instruction pointer (rip)** keeps track of which instruction comes next as the program runs.

**General-purpose registers** (rax, rbx, rcx, rdx, rsi, rdi, r8) hold numbers while the CPU does math and moves data around before saving results back to memory.

