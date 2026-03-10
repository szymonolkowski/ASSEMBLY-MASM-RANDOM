.686
.model flat
public _swap

.data
n dd 0
pos1 dd 0
pos2 dd 0

.code
_swap PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx
	
	mov eax, [ebp+8]
	mov ebx, [ebp+12] 
	mov n, ebx
	mov ebx, [ebp+16] 
	mov pos1, ebx
	mov ebx, [ebp+20] 
	mov pos2, ebx
	 
	cmp pos1, 0
	jb koniec_wrong
	mov ebx, n
	cmp pos1, ebx
	jae koniec_wrong

	cmp pos2, 0
	jb koniec_wrong
	mov ebx, n
	cmp pos2, ebx
	jae koniec_wrong

	mov ecx, pos1
	mov edx, [eax+ecx*4]
	mov ecx, pos2
	xchg edx, [eax+ecx*4]
	mov ecx, pos1
	mov [eax+ecx*4], edx
	jmp koniec_good

	koniec_good:
		mov eax, 1
		jmp koniec
	koniec_wrong:
		mov eax, 0
	koniec:
	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_swap ENDP
END