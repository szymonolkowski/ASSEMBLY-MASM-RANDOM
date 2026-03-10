.686
.model flat
extern __read : PROC
extern __write : PROC
extern _putchar : PROC
extern _ExitProcess@4 : PROC
public _main
.data
shift dd 10
n dd 0
p dd 0
ecx_d dd 0
edx_d dd 0
eax_d dd 0
counter dd 1
liczba_znakow dd 0
obszar db 12 dup (?)
dwanascie dd 13 ; mno¿nik
znaki db 202 dup (?)
.code
wyswietl_EAX PROC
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
	mov liczba_znakow, esi
	wypeln:
	or esi, esi
	jz wyswietl ; skok, gdy ESI = 0
	mov byte PTR znaki [esi], 30H ; kod spacji
	dec esi ; zmniejszenie indeksu
	jmp wypeln
	wyswietl:
	mov byte PTR znaki [0], 0AH ; kod nowego wiersza
	mov byte PTR znaki [11], 0AH ; kod nowego wiersza
	; wyœwietlenie cyfr na ekranie

	mov edx, 0
	mov esi, liczba_znakow
	mov edi, esi
	mov ebp, 10
	movzx ecx, cl
	sub ebp, ecx
	dec ebp
	cmp ebp, esi
	jb zmien
	jmp loopik
	zmien:
		mov esi, ebp
	loopik:
		cmp dl, 0AH
		je konic
		mov dl, znaki[esi+1]
		mov edi, esi
		mov ebp, shift
		sub ebp, edi
		xchg ebp, edi
		movzx ecx, cl
		cmp edi, ecx
		je put_dot
		inc esi
		pusha
		push edx ; adres wyœw. obszaru
		call _putchar ; wyœwietlenie liczby na ekranie
		add esp, 4 ; usuniêcie parametrów ze stos
		popa
		jmp loopik
		put_dot:
			mov edx, '.'
			pusha
			push edx ; adres wyœw. obszaru
			call _putchar ; wyœwietlenie liczby na ekranie
			add esp, 4
			popa
			add shift, 100
			jmp loopik
	konic:
	popa
	ret
	wyswietl_EAX ENDP

_main PROC
	mov eax, 155
	mov cl, 1
	call wyswietl_EAX
	push 0
	call _ExitProcess@4
_main ENDP
END