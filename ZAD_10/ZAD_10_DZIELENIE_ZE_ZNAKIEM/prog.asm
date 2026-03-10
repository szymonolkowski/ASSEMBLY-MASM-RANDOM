.686
.model flat
public _dzielenie

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_dzielenie PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	mov edx, 0
	mov eax, [ebp+8]
	cmp eax, 0
	jge skip
	mov edx, -1
	skip:
	mov ebx, [ebp+12]
	mov ebx, [ebx]
	IDIV ebx

	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_dzielenie ENDP
END