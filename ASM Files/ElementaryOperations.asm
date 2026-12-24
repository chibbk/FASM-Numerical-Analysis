TITLE x87 demo: basic arithmetic with 3 and 4

INCLUDE Irvine32.inc

.data
    ; integers
    x       DWORD 3
    y       DWORD 4

    ; integer results
    sum     DWORD ?
    diff    DWORD ?
    prod    DWORD ?

    ; real (floating-point) result for x / y
    quotR   REAL8 ?



.code
main PROC

    ; ---------- x + y ----------


    fild x                    ; ST0 = x
    fild y                    ; ST0 = y, ST1 = x
    faddp st(1), st(0)        ; ST0 = x + y
    fistp sum                 ; store as integer

    mov  eax, sum
    call WriteInt
    call Crlf

    ; ---------- x - y  ----------


    fild x
    fild y
    fsubp st(1), st(0)        ; ST0 = x - y
    fistp diff

    mov  eax, diff
    call WriteInt
    call Crlf

    ; ---------- x * y  ----------


    fild x
    fild y
    fmulp st(1), st(0)        ; ST0 = x * y
    fistp prod

    mov  eax, prod
    call WriteInt
    call Crlf

    ; ---------- x / y (floating-point) ----------


    fild x                    ; ST0 = x
    fild y                    ; ST0 = y, ST1 = x
    fdivp st(1), st(0)        ; ST0 = x / y = 0.75

    ; store as REAL8
    fstp quotR                ; quotR = 0.75

    ; reload and print as float
    fld  quotR                ; ST0 = quotR (0.75)
    call WriteFloat           ; Irvine32 prints ST0 as a float
    call Crlf

    exit
main ENDP
END main
