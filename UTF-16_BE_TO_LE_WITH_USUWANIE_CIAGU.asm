; wczytywanie i wyœwietlanie tekstu wielkimi literami
; (inne znaki siê nie zmieniaj¹)
.686
.model flat
extern _ExitProcess@4 : PROC
extern _MessageBoxW@16 : PROC ; (dwa znaki podkreœlenia)
public _main


.data
tekst_pocz        db 0,'T',0,'o',0,' ',0,'j',0,'e',0,'s',0,'t',0,' ',0,'k',0,'o',0,'k',0,'o',0, 'n',0,'.',0
koniec_t        db ?

lancuch_do_usuniecia db 'k', 'o', 0


.code
_main PROC
; zamiana utf-16 BE na LE
    mov eax, 0
    mov ebx, 0
    mov edx, OFFSET koniec_t
    mov esi, OFFSET tekst_pocz
zamiana:    
    mov al, [esi]
    xchg al, [esi+1]
    mov [esi], al

add esi, 2
cmp esi, OFFSET koniec_t
jb zamiana

    mov eax, 0
    mov ebx, OFFSET lancuch_do_usuniecia
    mov edx, OFFSET koniec_t
    mov esi, OFFSET tekst_pocz
    mov ecx, 0
usuwanie:
    mov edi, 4
    mov al, [esi]
    cmp al, [ebx]
    je usun_test
    jmp koniec
    usun_test:
        add ebx, 1
        mov cl, [esi+2]
        cmp cl, [ebx]
        jne koniec
    usun:
        mov al, [esi+edi]
        mov [esi+edi-4], al
        add edi, 2
        lea ecx, [esi+edi]
        cmp ecx, OFFSET koniec_t
        jb usun
        sub esi, 2
koniec:
    mov ebx, OFFSET lancuch_do_usuniecia 
    add esi, 2
    cmp esi, OFFSET koniec_t
    jb usuwanie

    push 0
    push OFFSET tekst_pocz
    push OFFSET tekst_pocz
    push 0
    call _MessageBoxW@16
    call _ExitProcess@4 ; zakoñczenie programu
_main ENDP
END