format PE console
entry start

include '..\INCLUDE\win32a.inc'

section '.data' data readable writeable
msg db "Hello 32-bit assembly",0

section '.code' code readable executable
start:
    push msg
    call [printf]        ; stdcall uses push args
    push 0
    call [ExitProcess]

section '.idata' import data readable
    library kernel32,'kernel32.dll',\
            msvcrt,'msvcrt.dll'
    import kernel32, ExitProcess,'ExitProcess'
    import msvcrt, printf,'printf'
