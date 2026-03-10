.686
.model flat
extern __read : PROC
extern __write : PROC
extern _ExitProcess@4 : PROC
public _main
.data
dzielna dd 0
dzielnik dd 0
reszta dd 0
counter dd 1
liczba_znakow dd 0
konic db 10
obszar db 12 dup (?)
dwadziescia dd 20 ; mno¿nik
znaki db 12 dup (?)

.code
wczytaj_do_EAX PROC
	push ebx
	push ecx
	push edx
	push esi
	push edi

	push dword PTR 12
	push dword PTR OFFSET obszar
	push dword PTR 0
	call __read 
	add esp, 12
	mov liczba_znakow, eax
	mov eax, 0
	mov ebx, OFFSET obszar 
	sub liczba_znakow, 2
	add ebx, liczba_znakow
	mov esi, 0
	mov edi, 0
	pobieraj_znaki:
		mov cl, [ebx] 
		dec ebx 
		;czy litera
		cmp cl, 'a'
		jae m_litera
		cmp cl, 'A'
		jae d_litera
		cmp cl,10 
		je byl_enter 

		cmp cl, '0'
		jb byl_enter
		cmp cl, '9'
		ja byl_enter
		sub cl, 30H 
		movzx ecx, cl 
		jmp mnoznik
		d_litera:
			sub cl, 'A' - 10
			movzx ecx, cl 
			jmp mnoznik
		m_litera:
			sub cl, 'a' - 10
			movzx ecx, cl 
			jmp mnoznik
		mnoznik:
			mov esi, eax

			mov eax, OFFSET obszar
			add eax, liczba_znakow
			mov liczba_znakow, eax
			dec liczba_znakow

			mov eax, 1
			cmp ebx, liczba_znakow
			je skip
			potenga:
				mul dword PTR dwadziescia
				dec counter
				jnz potenga
			skip:
			inc edi
			mov counter, edi
			xchg eax, esi
			xchg eax, ecx
			mul esi
			xchg eax, ecx
			add eax, ecx 
		jmp pobieraj_znaki 
	
	byl_enter:

	pop edi
	pop esi
	pop edx
	pop ecx
	pop ebx

	ret
wczytaj_do_EAX ENDP


wyswietl_EAX_EDX PROC
pusha
mov esi, 6 ; indeks w tablicy 'znaki'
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


mov znaki [7], ','
mov ecx, 1000
mov eax, reszta
mov edx, 0
mul ecx
div dzielnik
mov ecx, 10
reszta_ptl:
	mov edx, 0 ; zerowanie starszej czêœci dzielnej
	div ebx ; dzielenie przez 10, reszta w EDX,
	; iloraz w EAX
	add dl, 30H ; zamiana reszty z dzielenia na kod
	mov znaki [ecx], dl; zapisanie cyfry w kodzie ASCII
	dec ecx
	cmp eax, 0
	jne reszta_ptl	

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
push dword PTR 12 ; liczba wyœwietlanych znaków
push dword PTR OFFSET znaki ; adres wyœw. obszaru
push dword PTR 1; numer urz¹dzenia (ekran ma numer 1)
call __write ; wyœwietlenie liczby na ekranie
add esp, 12 ; usuniêcie parametrów ze stos
popa

popa
ret
wyswietl_EAX_EDX ENDP

dodaj PROC
	mov ebx, [esp]
	add [esp], dword ptr 12
	mov dx, 0
	mov dh, [ebx+9]
	sub dh, [ebx+7]
	ret
dodaj ENDP

_main PROC
	call wczytaj_do_EAX
	mov dzielna, eax
	mov eax, 0
	call wczytaj_do_EAX
	mov dzielnik, eax
	mov eax, 0
	mov eax, dzielna
	mov edx, 0
	div dzielnik
	mov reszta, edx
	call wyswietl_EAX_EDX
	
	call _ExitProcess@4
_main ENDP
END