.686
.model flat
extern _malloc : PROC
public _tablica_nieparzystych
.data
liczba_nieparzysta dd 0
licznik_nieparzystych dd 0
liczby_parzyste dd 0

.code
_tablica_nieparzystych PROC
	push ebp
	mov ebp, esp
	add ebp, 8
	push ecx
	push edx
	push ebx
	push esi
	mov ecx, [ebp+4]
	mov ecx, [ecx]
	mov edx, [ebp]
	mov eax, 0
	mov ebx, 0
	mov esi, 0
	check_num:
		clc
		bt dword ptr [edx+esi], 0
		jnc next
		inc eax
		jmp next_np
		next:
			inc liczby_parzyste
			next_np:
			add esi, 4
			loop check_num

	cmp eax, 0
	je koniec
	mov ecx, [ebp+4]
	mov ecx, [ecx]
	cmp eax, ecx
	jne good
	mov eax, 0
	jmp koniec
	good:
	mov licznik_nieparzystych, eax
	mov edx, 0
	mov edx, 4
	mul edx
	push eax
	call _malloc
	add esp, 4
	mov liczba_nieparzysta, eax
	mov esi, 0
	mov ecx, [ebp+4]
	mov ecx, [ecx]
	mov edx, [ebp]

	check_num_2:
		clc
		bt dword ptr [edx+esi], 0
		jnc next_2
		mov ebx, [edx+esi]
		mov [eax], ebx
		add eax, 4
		next_2:
			add esi, 4
			loop check_num_2

	
	mov eax, liczba_nieparzysta
	koniec:
	xchg eax, liczby_parzyste
	mov ecx, [ebp+4]
	mov [ecx], eax
	xchg eax, liczby_parzyste
	pop esi
	pop ebx
	pop edx
	pop ecx
	pop ebp
	ret
_tablica_nieparzystych ENDP
END