.686
.model flat
extern __read : PROC
extern __write : PROC
extern _putchar : PROC
extern _MessageBoxW@16 : PROC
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
znaki dw 12 dup (?)

.code
wyswietl_EAX PROC
pusha
mov esi, 10 ; indeks w tablicy 'znaki'
mov ebx, 14 ; dzielnik równy 10
konwersja:
	mov edx, 0 ; zerowanie starszej czêœci dzielnej
	div ebx ; dzielenie przez 10, reszta w EDX,
	; iloraz w EAX
	cmp dx, 10
	jae literki
	add dx, 30H ; zamiana reszty z dzielenia na kod
	mov znaki[esi*2], dx
	dec esi
	; ASCII
	cmp eax, 0 ; sprawdzenie czy iloraz = 0
	jne konwersja ; skok, gdy iloraz niezerowy
	jmp koniec
	literki:
		add dx, 'A' - 10
		mov znaki[esi*2], dx
		dec esi
		cmp eax, 0 ; sprawdzenie czy iloraz = 0
		jne konwersja ; skok, gdy iloraz niezerowy

koniec:
	pusha
	push 0
	lea esi, [OFFSET znaki+esi*2+2]
	push esi
	push esi
	push 0 ; adres wyœw. obszaru
	call _MessageBoxW@16 ; wyœwietlenie liczby na ekranie
	popa
popa
ret
wyswietl_EAX ENDP

_main PROC
	mov eax, 14
	call wyswietl_EAX
	push 0
	call _ExitProcess@4
_main ENDP
END