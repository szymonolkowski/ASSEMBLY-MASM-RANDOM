.686
.model flat
extern __read : PROC
extern __write : PROC
extern _putchar : PROC
extern _ExitProcess@4 : PROC
public _main
.data
n dd 0
p dd 0
counter dd 1
liczba_znakow dd 0
konic db 10
obszar db 12 dup (?)
dwanascie dd 13 ; mno¿nik
znaki db 12 dup (?)

.code
wyswietl_EAX PROC
pusha
mov esi, 10 ; indeks w tablicy 'znaki'
mov ebx, 20 ; dzielnik równy 10
konwersja:
	mov edx, 0 ; zerowanie starszej czêœci dzielnej
	div ebx ; dzielenie przez 10, reszta w EDX,
	; iloraz w EAX
	cmp dl, 10
	jae literki
	add dl, 30H ; zamiana reszty z dzielenia na kod
	mov znaki[esi], dl
	dec esi
	; ASCII
	cmp eax, 0 ; sprawdzenie czy iloraz = 0
	jne konwersja ; skok, gdy iloraz niezerowy
	jmp koniec
	literki:
		add dl, 'A' - 10
		mov znaki[esi], dl
		dec esi
		cmp eax, 0 ; sprawdzenie czy iloraz = 0
		jne konwersja ; skok, gdy iloraz niezerowy

koniec:
	inc esi
	cmp esi, 11
	je ending
	pusha
	mov dl, znaki[esi]
	push edx ; adres wyœw. obszaru
	call _putchar ; wyœwietlenie liczby na ekranie
	add esp, 4 ; usuniêcie parametrów ze stos
	popa
	jmp koniec
ending:
popa
ret
wyswietl_EAX ENDP

_main PROC
	mov eax, 017Ch
	call wyswietl_EAX
	push 0
	call _ExitProcess@4
_main ENDP
END