.686
.model flat
extern _malloc : PROC
public _dodaj
.data
tablica dd 0
len dd 0
len_cpy dd 0
cyfra dd 0
plus_jeden dw 0

.code
_dodaj PROC
	push ebp
	mov ebp, esp
	add ebp, 8
	push ebx
	push ecx
	push edx
	push esi

	mov ebx, [ebp] ;adres tablicy z pierwsza liczba
	mov tablica, ebx
	mov ebx, [ebp+4] ; cyfra do dodania
	mov cyfra, ebx
	
	mov ebx, tablica
	mov eax, 0
	check_len:
		mov ax, [ebx]
		inc len
		add ebx, 2
		cmp ax, 0
		jne check_len
	dec len
	mov ebx, tablica
	mov ecx, len
	movzx ebx, byte ptr [ebx+ecx*2-2]
	sub ebx, 30h
	sub cyfra, 30h
	add ebx, cyfra
	cmp ebx, 9
	ja carry

	mov eax, len
	inc eax
	shl eax, 1
	push eax
	call _malloc
	add esp, 4

	mov ecx, len
	mov esi, 0
	mov edx, 0
	wypelnianie_tab:
		cmp ecx, 1
		jne write_normal
			push ecx
			push ebx

			mov ecx, len
			mov ebx, tablica
			movzx ebx, byte ptr [ebx+ecx*2-2]
			add ebx, cyfra
			mov dx, bx
			pop ebx
			pop ecx
			jmp wpisz
		write_normal:
			mov ebx, tablica
			mov dx, [ebx]
			wpisz:
			mov word ptr [eax+esi*2], dx
			add ebx, 2
			inc esi
			loop wypelnianie_tab

	mov ecx, len
	add ecx, ecx
	mov word ptr [eax+ecx],  0h
	jmp ending
	carry:
		mov eax, len
		inc eax
		inc eax
		shl eax, 1
		push eax
		call _malloc
		add esp, 4

		mov esi, len
		shl esi, 1
		mov edx, 0
		mov ebx, tablica
		mov ecx, len
		shl ecx, 1
		add ebx, ecx
		sub ebx, 2

		mov dx, [ebx]
		add dx, word ptr cyfra
		sub dx, 10
		mov plus_jeden, 1
		mov word ptr [eax+esi], dx
		sub esi, 2
		sub ebx, 2

		mov ecx, len
		dec ecx
		wypelnianie_tab_carry:
			mov dx, [ebx]
			add dx, plus_jeden
			mov plus_jeden, 0
			cmp dx, 9
			jna wypisz_reszte
			sub dx, 10
			mov plus_jeden, 1
			wypisz_reszte:
			mov word ptr [eax+esi], dx
			sub ebx, 2
			sub esi, 2
			loop wypelnianie_tab_carry


		mov cx, plus_jeden
		cmp cx, 1
		jne ending_zeros
		add cx, 30h
		mov word ptr [eax+esi], cx
		ending_zeros:

	; wype³niæ tablice wartoœciamy pierwszymi i dodaæ o jedno wiêcej miejsce
	; krok 1:
		; dodaæ cyfrê do ostatniego [index]
		; odj¹æ 10
		; dodaæ 1 do kolejnego
		; krok 1


	;push eax
	;call _malloc
	;add esp, 4

	
	ending:
	mov tablica, eax
	mov eax, [ebp+8]
	mov ebx, eax
	mov eax, tablica
	mov [ebx], eax

	pop esi
	pop edx
	pop ecx
	pop ebx
	pop ebp
	ret
_dodaj ENDP
END