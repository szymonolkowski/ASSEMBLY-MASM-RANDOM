.686
.model flat
public _isPalindrom

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_isPalindrom PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	mov eax, [ebp+12]
	cmp eax, 0
	je koniec_true
	cmp eax, 1
	je koniec_true
	mov eax, [ebp+8]
	mov ebx, [ebp+12]
	mov dx, [eax]
	dec ebx
	cmp dx, [eax + ebx*2]
	jne koniec_false
	inc ebx


	sub ebx, 2
	push ebx
	add eax, 2
	push eax
	call _isPalindrom
	add esp, 8

	koniec_true:
		mov eax, 1
		jmp koniec
	koniec_false:
		mov eax, 0
		jmp koniec

	koniec:
	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_isPalindrom ENDP
END