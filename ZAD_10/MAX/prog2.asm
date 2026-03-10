.686
.XMM
.model flat
public _szybki_max
.data
t_1 dd 0
t_2 dd 0
wynik dd 0
nums dd 0

.code
_szybki_max PROC
	push ebp
	mov ebp, esp
	push ebx
	push ecx
	push edx
	push esi
	
	mov eax, [ebp+8]
	mov t_1, eax
	mov eax, [ebp+12]
	mov t_2, eax
	mov eax, [ebp+16]
	mov wynik, eax
	mov eax, [ebp+20]
	mov nums, eax

	mov ecx, nums
	mov edi, wynik

	ptl:
		mov eax, t_1
		movdqu xmm0, [eax]
		mov eax, t_2
		movdqu xmm1, [eax]
		PMAXSW xmm0, xmm1
		movdqu [edi], xmm0

		add edi, 16
		add t_1, 16
		add t_2, 16
		sub ecx, 8
		cmp ecx, 0
		jne ptl

	
	;nums zawsze podzielne przez 8
	;PMAXxx - u¿yæ

	pop esi
	pop edx
	pop ecx
	pop ebx
	pop ebp
	ret
_szybki_max ENDP
END