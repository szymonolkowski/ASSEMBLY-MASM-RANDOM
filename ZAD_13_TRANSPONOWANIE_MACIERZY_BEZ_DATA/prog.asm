.686
.model flat
extern _malloc : PROC
public _transpose

.data
.code
_transpose PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	mov edx, 0
	mov eax, [ebp+16]
	mul dword ptr [ebp+12]
	mov edx, 0
	mov edi, 4
	mul edi
	push eax
	call _malloc
	add esp, 4

	mov ebx, [ebp+8]
	mov edx, [ebp+12] ;k = 3
	;mov ecx, [ebp+12] ;l = 4
	mov ecx, 0
	mov esi, 0
	mov edi, eax
	push eax
	mov eax, [ebp+16]
	ptl:
		adding:
			mov esi, [ebx+ecx*4]
			mov [edi], esi
			add ecx, [ebp+16]
			dec edx
			add edi, 4
			cmp edx, 0
			je next
			jmp adding
		next:
			add ebx, 4
			mov ecx, 0
			mov edx, [ebp+12]
			dec eax
			cmp eax, 0
			jne ptl


	pop eax

	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_transpose ENDP
END