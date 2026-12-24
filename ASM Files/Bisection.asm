INCLUDE Irvine32.inc

.data
    msgResult  BYTE 0Dh,0Ah,"Approximation = ",0

    a      REAL8 1.0        ; left endpoint
    b      REAL8 2.0        ; right endpoint
    m      REAL8 0.0        ; midpoint
    fa     REAL8 0.0        ; f(a)
    fm     REAL8 0.0        ; f(m)
    prod   REAL8 0.0        ; fa * fm
    two    REAL8 2.0
    half   REAL8 0.5
    tol    REAL8 0.0001     ; tolerance (1e-4)

.code
main PROC

    call BisectionSqrt2

    mov  edx, OFFSET msgResult
    call WriteString

    fld  m
    call WriteFloat
    call Crlf

    exit
main ENDP


BisectionSqrt2 PROC
BisectionLoop:

    ; m = (a + b) / 2
    fld  a
    fadd b
    fld  half
    fmulp st(1), st(0)   
    fstp m                 
    ; fa = a^2 - 2
    fld  a
    fmul st(0), st(0)       ; st0 = a*a
    fsub two                ; st0 = a^2 - 2
    fstp fa                 ; store fa

    ; fm = m^2 - 2
    fld  m
    fmul st(0), st(0)       ; st0 = m*m
    fsub two
    fstp fm                 ; store fm

    ; prod = fa * fm
    fld  fa                 ; st0 = fa
    fmul qword ptr fm       ; st0 = fa * fm  (fm is memory)
    fstp prod              


    fld  prod             
    ftst                    ; compare st0 with +0.0 (sets status bits)
    fnstsw ax               ; store FPU status word into AX (use FNSTSW for safety)
    sahf                    ; transfer AH -> FLAGS
    jbe  SignChange         ;checking if the sign changed

    ; if no sign change
    fld  m
    fstp a
    jmp  CheckTolerance

SignChange:
    ; sign change -> b = m
    fld  m
    fstp b

CheckTolerance:
    ; check if |b - a| > error
    fld  b                  ; st0 = b
    fsub a                  ; st0 = b - a
    fabs                    ; st0 = |b - a|
    fld  tol                ; st0 = tol, st1 = |b-a|
    fxch st(1)              ; st0 = |b-a|, st1 = tol
    fcomip st(0), st(1)     ; compare |b-a| ? tol, pop st0
    fstp st(0)              ; pop remaining tol
    ja   BisectionLoop      ; if |b-a| > tol, loop

    ret
BisectionSqrt2 ENDP

END main
