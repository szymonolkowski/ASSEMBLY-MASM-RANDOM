.686
.model flat
extern _malloc : PROC
public _convert_to_bin

.data
adres dd 0
.code
_convert_to_bin PROC
	push ebp
	mov ebp, esp
	push ecx
	push edx
	push ebx
	push esi
	;ecx:edx
	

	mov eax, 256
	push eax
	call _malloc
	add esp, 4

	mov ecx, [ebp+12]
	mov edx, [ebp+8]

	mov esi, 0
	mov ebx, eax
	ptl:
		cmp edx, 0
		je check_ecx
		wroc:
		add esi, 2
		shr ecx, 1
		rcr edx, 1
		jc daj_jeden
		mov [ebx], word ptr '0'
		add ebx, 2
		jmp ptl
		daj_jeden:
			mov [ebx], word ptr '1'
			add ebx, 2
			jmp ptl
		check_ecx:
		cmp ecx, 0
		jne wroc

	mov [ebx], word ptr 0
	sub esi, 2
	mov adres, eax
	mov ecx, 0
	zamiana:
		mov dx, [eax+ecx]
		xchg dx, [eax+esi]
		mov [eax+ecx], dx
		add ecx, 2
		sub esi, 2
		cmp ecx, esi
		jae koniec
		jmp zamiana
	koniec:

	mov eax, adres
	pop esi
	pop ebx
	pop edx
	pop ecx
	pop ebp
	ret
_convert_to_bin ENDP
END