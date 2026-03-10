.686
.model flat
extern _GetLocalTime@4 : PROC
public _daj_czas

.data
struct_czas dw 8 dup (0)

.code
_daj_czas PROC
	push ebp
	mov ebp, esp
	push ecx
	push ebx
	push esi
	push edi
	push edx
	
	push OFFSET struct_czas
	call _GetLocalTime@4
	mov edx, [ebp+8]
	mov bx, [struct_czas][8];godz
	mov [edx], bl
	mov bx, [struct_czas][10];min
	add edx, 1
	mov [edx], bl




	pop edx
	pop edi
	pop esi
	pop ebx
	pop ecx
	pop ebp
	ret
_daj_czas ENDP
END