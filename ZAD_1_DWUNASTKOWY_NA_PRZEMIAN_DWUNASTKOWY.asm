.686
.model flat
extern __read : PROC
extern __write : PROC
extern _ExitProcess@4 : PROC
public _main
.data
n dd 0
p dd 0
counter dd 1
liczba_znakow dd 0
konic db 10
obszar db 12 dup (?)
dwanascie dd 12 ; mno¿nik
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
	mov edi, 1
	pobieraj_znaki:
		mov cl, [ebx] 
		dec ebx 
		;czy litera
		cmp cl, 'A'
		je d_litera
		cmp cl, 'B'
		je d_litera
		cmp cl, 'a'
		je m_litera
		cmp cl, 'b'
		je m_litera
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
				mul dword PTR dwanascie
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



wyswietl_EAX PROC
	pusha
	mov esi, 10
	konwersja:
		mov edx, 0
		div dword ptr dwanascie
		
		cmp dl, 10
		jb liczby
		cmp dl, 10
		jne b_lit
		mov dl, 'A'
		mov znaki [esi], dl
		dec esi 
		cmp eax, 0
		jne konwersja
		jmp wypeln
		b_lit:
		cmp dl, 11
		mov dl, 'B'
		mov znaki [esi], dl
		dec esi 
		cmp eax, 0
		jne konwersja 
		jmp wypeln
		liczby:
			add dl, 30H
			mov znaki [esi], dl
			dec esi 
			cmp eax, 0
			jne konwersja 

	wypeln:
		or esi, esi
		jz wyswietl
		mov byte PTR znaki [esi], 20H
		dec esi
		jmp wypeln
	wyswietl:
		mov byte PTR znaki [0], 0AH
		mov byte PTR znaki [11], 0AH

	pusha
	push dword PTR 12 
	push dword PTR OFFSET znaki 
	push dword PTR 1
	call __write 
	add esp, 12
	popa

	popa
	ret
wyswietl_EAX ENDP


_main PROC
	call wczytaj_do_EAX
	cmp eax, 0
	je koniec
	mov n, eax
	call wczytaj_do_EAX
	cmp eax, 0
	je koniec
	mov p, eax
	call wyswietl_EAX
	dec n
	mov ebx, 1
	pentla:
		mov eax, p
		sub eax, ebx
		inc ebx
		call wyswietl_EAX
		dec n
		jz koniec
		mov eax, p
		add eax, ebx
		inc ebx
		call wyswietl_EAX
		dec n
		jnz pentla

	koniec:
	push 0
	call _ExitProcess@4
_main ENDP
END