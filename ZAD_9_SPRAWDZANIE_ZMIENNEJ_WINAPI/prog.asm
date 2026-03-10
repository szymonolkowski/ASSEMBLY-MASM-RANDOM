.686
.model flat
extern _malloc : PROC
extern _wcstoll : PROC
extern _GetEnvironmentVariableW@12 : PROC
public _rozmiar

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_rozmiar PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	mov eax, [ebp + 8]
	
	push 0
	push 0
	push eax
	call _GetEnvironmentVariableW@12

	cmp eax, 0
	jne skip
	mov eax, -1
	skip:

	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_rozmiar ENDP
END