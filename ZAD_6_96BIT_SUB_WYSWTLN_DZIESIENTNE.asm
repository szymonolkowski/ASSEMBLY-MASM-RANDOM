.686
.model flat
extern __read : PROC
extern __write : PROC
extern _putchar : PROC
extern _ExitProcess@4 : PROC
public _main
.data
shift db 4
n dd 0
p dd 0
ecx_d dd 0
edx_d dd 0
eax_d dd 0
counter dd 1
liczba_znakow dd 0
konic db 10
obszar db 12 dup (?)
dwanascie dd 13 ; mno¿nik
znaki db 202 dup (?)
.code
wczytaj_do_EAX_hex PROC
	push ebx
	push esi
	push ebp
	push edi
	sub esp, 25 ; rezerwacja poprzez zmniejszenie ESP
	mov esi, esp ; adres zarezerwowanego obszaru pamiêci
	push dword PTR 25 ; max iloœæ znaków wczytyw. liczby
	push esi ; adres obszaru pamiêci
	push dword PTR 0; numer urz¹dzenia (0 dla klawiatury)
	call __read ; odczytywanie znaków z klawiatury
	; (dwa znaki podkreœlenia przed read)
	add esp, 12 ; usuniêcie parametrów ze stosu
	mov eax, 0 ; dotychczas uzyskany wynik
	mov ebp, 0 
	mov ecx, 0
	mov edx, 0
	pocz_konw:
		mov dl, [esi] ; pobranie kolejnego bajtu
		inc esi ; inkrementacja indeksu
		cmp dl, 10 ; sprawdzenie czy naciœniêto Enter
		je gotowe ; skok do koñca podprogramu
		; sprawdzenie czy wprowadzony znak jest cyfr¹ 0, 1, 2 , ..., 9
		cmp dl, '0'
		jb pocz_konw ; inny znak jest ignorowany
		cmp dl, '9'
		ja sprawdzaj_dalej
	sub dl, '0' ; zamiana kodu ASCII na wartoœæ cyfry
	dopisz:
		clc
		przesuwanie:
			shl eax, 1 ; przesuniêcie logiczne w lewo o 4 bity
			rcl ebp, 1
			rcl ecx, 1
			dec shift
			jnz przesuwanie
		mov shift, 4
		or al, dl ; dopisanie utworzonego kodu 4-bitowego
		 ; na 4 ostatnie bity rejestru EAX
		jmp pocz_konw ; skok na pocz¹tek pêtli konwersji
		; sprawdzenie czy wprowadzony znak jest cyfr¹ A, B, ..., F
	sprawdzaj_dalej:
		cmp dl, 'A'
		jb pocz_konw ; inny znak jest ignorowany
		cmp dl, 'F'
		ja sprawdzaj_dalej2
		sub dl, 'A' - 10 ; wyznaczenie kodu binarnego
		jmp dopisz
		; sprawdzenie czy wprowadzony znak jest cyfr¹ a, b, ..., f
	sprawdzaj_dalej2:
		cmp dl, 'a'
		jb pocz_konw ; inny znak jest ignorowany
		cmp dl, 'f'
		ja pocz_konw ; inny znak jest ignorowany
		sub dl, 'a' - 10
		jmp dopisz
	gotowe:
		add esp, 25
		pop edi
		mov edx, ebp
		pop ebp
		pop esi
		pop ebx
	ret
wczytaj_do_EAX_hex ENDP
wyswietl_ECX_EDX_EAX PROC
	pusha
	mov esi, 200 ; indeks w tablicy 'znaki'
	mov ebx, 10 ; dzielnik równy 10
	konwersja:
		;dzielenie ecx/10
		mov eax, ecx_d
		mov edx, 0
		div ebx
		mov ecx_d, eax
		
		mov eax, edx_d
		div ebx
		mov edx_d, eax

		mov eax, eax_d
		div ebx
		mov eax_d, eax
		;reszta poprawna w edx

		add dl, 30H ; zamiana reszty z dzielenia na kod
		; ASCII
		mov znaki [esi], dl; zapisanie cyfry w kodzie ASCII
		dec esi ; zmniejszenie indeksu
		cmp eax_d, 0 ; sprawdzenie czy iloraz = 0
		je check_edx
		jmp konwersja ; skok, gdy iloraz niezerowy
		check_edx:
			cmp edx_d, 0
			je check_ecx
			jmp konwersja
			check_ecx:
				cmp ecx_d, 0
				jne konwersja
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
		mov byte PTR znaki [201], 0AH ; kod nowego wiersza
		; wyœwietlenie cyfr na ekranie

	pusha
	push dword PTR 202 ; liczba wyœwietlanych znaków
	push dword PTR OFFSET znaki ; adres wyœw. obszaru
	push dword PTR 1; numer urz¹dzenia (ekran ma numer 1)
	call __write ; wyœwietlenie liczby na ekranie
	add esp, 12 ; usuniêcie parametrów ze stos
	popa

	popa
	ret
wyswietl_ECX_EDX_EAX ENDP
_main PROC
	call wczytaj_do_EAX_hex
	;edi:ebp:esi
	mov edi, ecx
	mov ebp, edx
	mov esi, eax
	call wczytaj_do_EAX_hex
	;ecx:edx:eax
	sub esi, eax
	sbb ebp, edx 
	sbb edi, ecx 
	mov eax_d, esi
	mov edx_d, ebp
	mov ecx_d, edi
	call wyswietl_ECX_EDX_EAX
	push 0
	call _ExitProcess@4
_main ENDP
END