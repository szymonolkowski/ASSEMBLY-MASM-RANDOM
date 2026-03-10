.686
.model flat
extern _malloc : PROC
extern _strtoll : PROC
public _convert_to_ARRAY

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_convert_to_ARRAY PROC
	push ebp
	mov ebp, esp
	push ecx
	push edx
	push ebx
	push esi
	push edi

	mov eax, 254
	shl eax, 3
	push eax
	call _malloc
	add esp, 4

	mov edi, eax
	mov adres, eax

	mov ebx, 0
	mov ecx, 0
	mov esi, [ebp+8]
	mov edx, 0
	ptl:
		mov bl, byte ptr [esi][ecx]
		cmp bl, 00
		je koniec
		cmp bl, 20h
		je next_liczba
		mov obszar[edx], bl
		inc edx
		inc ecx
		jmp ptl
		next_liczba:
			mov obszar[edx], 0
			push edx
			push ecx

			push system
			push OFFSET error
			push OFFSET obszar
			call _strtoll
			add esp, 12
			mov dword ptr [edi], eax
			mov dword ptr [edi+4], edx

			pop ecx
			pop edx
			add edi, 8
			mov edx, 0
			inc ecx
			jmp ptl



	koniec:
		mov obszar[edx-1], 0
		push edx
		push ecx

		push system
		push OFFSET error
		push OFFSET obszar
		call _strtoll
		add esp, 12
		mov dword ptr [edi], eax
		mov dword ptr [edi+4], edx

		pop ecx
		pop edx
		add edi, 8
		mov dword ptr [edi], 0
		mov dword ptr [edi+4], 0
		mov edx, 0
		mov eax, adres


	pop edi
	pop esi
	pop ebx
	pop edx
	pop ecx
	pop ebp
	ret
_convert_to_ARRAY ENDP
END