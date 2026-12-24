INCLUDE Irvine32.inc

.data



.code
main PROC

    call Clrscr


    call ReadInt        ; user input ? EAX

    mov  ebx, eax       ; EBX = n
    call factorial      ; result returned in EAX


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
