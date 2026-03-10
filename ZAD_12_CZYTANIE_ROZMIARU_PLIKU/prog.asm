.686
.model flat
extern _FindFirstFileA@8 : PROC
public _rozmiar

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10
data dd 0


.code
_rozmiar PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	
	sub esp, 320
	mov esi, esp

	push esi
	push [ebp+8]
	call _FindFirstFileA@8

	cmp eax, -1
	je koniec

	mov eax, [esi+32]
	mov edx, [esi+28]

	koniec:
	add esp, 320
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_rozmiar ENDP
END