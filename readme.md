<p align="center">
  <img src="images/banner.svg" alt="Mathematical Programming Languages: MATLAB, R and x86/x87 Assembly. Shooting stars land on the curve x² − 2, closing in on √2 with the bisection method." width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/MATLAB-000000?style=for-the-badge" alt="MATLAB">
  <img src="https://img.shields.io/badge/R-000000?style=for-the-badge&amp;logo=r&amp;logoColor=9fd8ff" alt="R">
  <img src="https://img.shields.io/badge/x86%20%2F%20x87%20Assembly-000000?style=for-the-badge" alt="x86 / x87 Assembly">
</p>

This project solves the same math problems in three programming languages: **MATLAB**, covered in the MTH 243 course at the American University of Sharjah; **R**, an open-source MATLAB alternative; and **Assembly**, specifically the x86 architecture and its x87 floating-point unit.

There are 19 code files and 2 plots. The [full report](Mathematical%20Operations%20in%20Programming%20Languages.pdf) walks through the code and its output.

<p align="center">
  <img src="images/streak.svg" alt="" width="100%">
</p>

## Outline

### MATLAB files

- [ElementaryOperations.m](MATLAB%20Files/ElementaryOperations.m): add, subtract, multiply and divide 3 and 4
- [Matrix.m](MATLAB%20Files/Matrix.m): solve the linear system Ax = b
- **Conditionals and loops**
  - [factorial_loop.m](MATLAB%20Files/Conditionals%26Loops/factorial_loop.m): factorial with a loop
  - [Testfactorial_loop.m](MATLAB%20Files/Conditionals%26Loops/Testfactorial_loop.m)
  - [after2020.m](MATLAB%20Files/Conditionals%26Loops/after2020.m): check whether a year is after 2020
  - [Testafter2020.m](MATLAB%20Files/Conditionals%26Loops/Testafter2020.m)
- **Bisection**
  - [bisection.m](MATLAB%20Files/Bisection/bisection.m): find a root by halving the interval
  - [testBisection.m](MATLAB%20Files/Bisection/testBisection.m): approximate √2 and plot it
  - [Bisectionplot.fig](MATLAB%20Files/Bisection/Bisectionplot.fig)

### R files

- [hello.R](R%20files/hello.R)
- [ElementaryOperations.R](R%20files/ElementaryOperations.R)
- [Matrix.R](R%20files/Matrix.R)
- **Loops and conditionals**
  - [factorial.R](R%20files/Loops%26Conditionals/factorial.R)
  - [after2020.R](R%20files/Loops%26Conditionals/after2020.R)
- **Bisection**
  - [Bisection.R](R%20files/Bisection/Bisection.R)
  - [Bisectionplot.pdf](R%20files/Bisection/Bisectionplot.pdf)

### Assembly files

- [hello.asm](ASM%20Files/hello.asm)
- [ElementaryOperations.asm](ASM%20Files/ElementaryOperations.asm): arithmetic on the x87 register stack
- [Bisection.asm](ASM%20Files/Bisection.asm): √2 with x87 floating point
- **Loops and conditionals**
  - [Factorial.asm](ASM%20Files/Loop%26Conditionals/Factorial.asm)
  - [after2020.asm](ASM%20Files/Loop%26Conditionals/after2020.asm)

## The bisection method

If a continuous function has opposite signs at two points, it must cross zero somewhere between them. Bisection keeps halving that interval and holds on to the half where the sign changes.

Here f(x) = x² − 2 on [1, 2], so the root is √2. With a tolerance of 10⁻⁴ it takes 14 steps. The banner above shows the first few.

## Running the code

- **MATLAB:** open a folder and run its test script, such as `testBisection`.
- **R:** run a script in RStudio, or with `Rscript hello.R`.
- **Assembly:** `hello.asm` builds with [FASM](https://flatassembler.net/download.php). The other files use MASM syntax and the [Irvine32](https://github.com/surferkip/asmbook) library. All of them target 32-bit Windows.
