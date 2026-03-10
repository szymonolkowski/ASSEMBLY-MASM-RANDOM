.686
.model flat
extern _malloc : PROC
extern _wcstoll : PROC
public _add_64

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_add_64 PROC
	push ebp
	mov ebp, esp
	push ecx
	push edx
	push ebx
	push esi
	push edi

	push system
	push error
	push [ebp+8]
	call _wcstoll
	add esp, 12
	mov esi, eax

	push system
	push error
	push [ebp+12]
	call _wcstoll
	add esp, 12

	add eax, esi
	pop edi
	pop esi
	pop ebx
	pop edx
	pop ecx
	pop ebp
	ret
_add_64 ENDP
END