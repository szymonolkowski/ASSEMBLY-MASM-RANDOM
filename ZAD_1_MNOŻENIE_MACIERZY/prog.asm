.686
.model flat
public _Matmul
.data
	k dd 0
	k_not_8 dd 0
	l dd 0
	l_8 dd 0
	m dd 0	
	m_multi dd 0
	zero dd 0
	wynik dq 99 dup(?)
.code
_Matmul PROC
	push ebp
	mov ebp, esp
	push ebx
	push ecx
	push edx
	push esi
	
	;pierwsza musi mieæ tyle kolumn co druga wierszyf
	;wiersze x kolumny

	mov esi, [ebp+8] ;A
	mov edi, [ebp+12] ;B
	mov eax, [ebp + 16]
	mov k_not_8, eax
	mov k, 8
	mul k
	mov k, eax
	mov eax, [ebp + 20]
	mov l, eax
	mov ebx, 8
	mul ebx
	mov l_8, eax
	mov eax, [ebp + 24]
	mov m, eax
	mov m_multi, eax
	mov eax, 0
	mov edx, 0
	mov ecx, l
	mov ebx, 0
	FINIT
	fldz
	mnozenie:
		fld qword ptr [esi+eax]
		fild dword ptr [edi+ebx*4]
		fmulp ST(1), ST(0)
		faddp ST(1), ST(0)

		add eax, 8
		cmp eax, l_8
		je wynik_add
		add ebx, m
		jmp mnozenie

		wynik_add:
			fstp qword ptr wynik[edx*8]
			add edx, 1
			cmp edx, m_multi
			je next_row
			add edi, 4
			mov ebx, 0
			mov eax, 0
			fldz
			jmp mnozenie

		next_row:
			push edx
			mov eax, k_not_8
			mul m
			pop edx
			cmp eax, edx
			je koniec
			mov ecx, m
			add m_multi, ecx
			add esi, l_8
			mov ecx, m
			dec ecx
			odejmowanko:
				sub edi, 4
				loop odejmowanko
			mov eax, 0
			mov ebx, 0
			fldz
			jmp mnozenie

	koniec:
	mov eax, OFFSET wynik
	pop esi
	pop edx
	pop ecx
	pop ebx
	pop ebp
	ret
_Matmul ENDP
END