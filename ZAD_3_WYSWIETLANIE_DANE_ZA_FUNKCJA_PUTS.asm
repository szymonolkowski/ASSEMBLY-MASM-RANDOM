.686
.model flat
extern __read : PROC
extern _puts : PROC
extern __write : PROC
extern _ExitProcess@4 : PROC
public _main
.data
znaki db 12 dup (?),0

.code
wyswietl132_nowy PROC
mov ebx, [esp]
mov eax, [ebx]
pusha
mov esi, 10 ; indeks w tablicy 'znaki'
mov ebx, 10 ; dzielnik równy 10
konwersja:
mov edx, 0 ; zerowanie starszej czêœci dzielnej
div ebx ; dzielenie przez 10, reszta w EDX,
; iloraz w EAX
add dl, 30H ; zamiana reszty z dzielenia na kod
; ASCII
mov znaki [esi], dl; zapisanie cyfry w kodzie ASCII
dec esi ; zmniejszenie indeksu
cmp eax, 0 ; sprawdzenie czy iloraz = 0
jne konwersja ; skok, gdy iloraz niezerowy
; wype³nienie pozosta³ych bajtów spacjami i wpisanie
; znaków nowego wiersza
wypeln:
or esi, esi
jz wyswietl ; skok, gdy ESI = 0
mov byte PTR znaki [esi], 20H ; kod spacji
dec esi ; zmniejszenie indeksu
jmp wypeln
wyswietl:
mov byte PTR znaki [0], 0AH ; kod nowego wiersza
mov byte PTR znaki [11], 0AH ; kod nowego wiersza
; wyœwietlenie cyfr na ekranie

pusha
push dword PTR OFFSET znaki ; adres wyœw. obszaru
call _puts ; wyœwietlenie liczby na ekranie
add esp, 4 ; usuniêcie parametrów ze stos
popa

popa
add [esp], dword ptr 4
ret
wyswietl132_nowy ENDP

_main PROC
	call wyswietl132_nowy
	dd 5

	
	call _ExitProcess@4
_main ENDP
END