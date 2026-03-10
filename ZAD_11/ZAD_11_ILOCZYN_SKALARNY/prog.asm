.686
.model flat
public _dot_product

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_dot_product PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	mov edi, [ebp+8]
	mov ebx, [ebp+12]
	mov ecx, [ebp+16]
	mov esi, 0
	skalar:
		mov edx, 0
		mov eax, [edi]
		mul dword ptr [ebx]
		add esi, eax
		add edi, 4
		add ebx, 4
		loop skalar

	mov eax, esi
	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_dot_product ENDP
END