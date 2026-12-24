INCLUDE Irvine32.inc

.data
    prompt  BYTE "Enter n: ", 0
    resultMsg BYTE "Factorial = ", 0

.code
main PROC

    call Clrscr

    ; Ask for n
    mov  edx, OFFSET prompt
    call WriteString
    call ReadInt        ; user input ? EAX

    mov  ebx, eax       ; EBX = n
    call factorial      ; result returned in EAX

    ; Print result
    mov  edx, OFFSET resultMsg
    call WriteString
    call WriteDec
    call Crlf

    exit
main ENDP


factorial PROC
    mov  eax, 1         ; result = 1

    cmp  ebx, 1
    jbe  done           ; if n <= 1 ? return 1

    mov  ecx, ebx       ; counter = n

fact_loop:
    mul  ecx            ; EAX = EAX * ECX
    loop fact_loop       ; ECX-- until 0

done:
    ret
factorial ENDP

END main
