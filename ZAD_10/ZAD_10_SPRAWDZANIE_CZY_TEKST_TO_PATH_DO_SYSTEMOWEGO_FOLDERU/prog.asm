.686
.model flat
extern _GetSystemDirectoryA@8 : PROC
public _check_system_dir

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)
error dd 0
system dd 10


.code
_check_system_dir PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx

	push 255
	push OFFSET obszar
	call _GetSystemDirectoryA@8

	mov edx, [ebp+8]
	mov ebx, 0
	cmpare:
		mov al, obszar[ebx]
		mov cl, [edx][ebx]
		cmp cl, 0
		je konic_dobrze
		cmp al, [edx][ebx]
		jne konic_zle
		inc ebx
		jmp cmpare
	konic_zle:
		mov eax, 0
		jmp koniec
	konic_dobrze:
		cmp al, 0
		jne konic_zle
		mov eax, 1
	koniec:
	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_check_system_dir ENDP
END