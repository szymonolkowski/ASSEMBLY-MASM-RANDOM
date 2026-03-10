.686
.model flat
extern _malloc : PROC
extern _wcstoll : PROC
public _kwadrat

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_kwadrat PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi

	mov eax, [ebp+8]
	mov edx, [ebp+12]
	cmp eax, 1
	je check_edx
	cmp eax, 0
	je check_edx
	again:

	mov ebx, eax
	mov ecx, edx

	sub eax, 2
	sbb edx, 0

	push edx
	push eax
	call _kwadrat
	;koncowy eax == nowy edx:eax + 4* stary edx:eax - 4
	add esp, 8
	;mno¿enie:
		shl ebx, 1
		rcl ecx, 1

		shl ebx, 1
		rcl ecx, 1

	sub ebx, 4
	sbb ecx, 0

	add eax, ebx
	adc edx, ecx
	
	jmp koniec
	check_edx:
		cmp edx, 0
		jne again


	koniec:

	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_kwadrat ENDP
END