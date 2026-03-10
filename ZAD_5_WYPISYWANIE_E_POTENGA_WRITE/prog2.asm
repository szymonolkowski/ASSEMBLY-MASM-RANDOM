.686
.model flat
extern __write : PROC 
extern _ExitProcess@4 : PROC

public _main
.data
	liczby dq 0.1, 0.2, 0.3, 0.4, 0.5,0.6, 0.7,0.8,0.9,1.0,0
	int_buf dd 0
	ascii_buf db 99 dup (0), 10
	frac_buf dd 0
	tysc dd 1000
	ujemna db 0
	cw_default  dw 0      ; tutaj bêdzie orygina³ FPU
	cw_floor    dw 0      ; tutaj wstawimy wersjê z floor
	counter db 3
.code
_main PROC
	finit
	fstcw cw_default           ; pobierz aktualny CW
	mov ax, cw_default
	or ax, 0400h               ; RC = 01 (round down)
	mov cw_floor, ax
	fldcw cw_floor             ; W£¥CZ round-down

	mov ebx, 0
	mov ecx, 10
	looping:
		mov counter, 3
		dec ecx
		fld liczby[ebx]
		fldl2e 
		fmulp st(1), st(0) 
		fst st(1)

		frndint
		fsub st(1), st(0) 
		fxch 
		f2xm1
		fld1
		faddp st(1), st(0)
		
		fscale
		fstp st(1)
		fst st(1)
		frndint
		fistp dword ptr int_buf  
		fst st(1)
		frndint
		fsubp st(1), st(0) 
		fimul dword ptr tysc ; np. liczba * 10000
		frndint
		fistp dword ptr [frac_buf]

		mov edi, OFFSET ascii_buf+98
	
		mov eax, dword ptr [frac_buf]
		
		conv_loop_start_frac:
		xor edx, edx
		mov esi, 10
		div esi
		add dl, '0'
		dec edi
		mov [edi], dl
		dec counter
		cmp counter, 0
		jne conv_loop_start_frac
		dec edi
		mov byte ptr [edi], ','

		mov eax, dword ptr [int_buf]
		cmp eax, 0
		jge conv_loop_start
		mov ujemna, 1
		conv_loop_start:
		xor edx, edx
		mov esi, 10
		div esi
		add dl, '0'
		dec edi
		mov [edi], dl
		cmp eax, 0
		jne conv_loop_start
		push edi

		cmp ujemna, 1
		jne skip

		dec edi
		mov byte ptr [edi], '-'
		
		
		skip:
		push ecx
		lea eax, [OFFSET ascii_buf+98]
		sub eax, edi
		add eax, 2
		push eax
		push edi
		push 1
		call __write
		add esp, 12
		pop ecx

		add ebx, 8

		cmp ecx, 0
		jg looping
		koniec:
	call _ExitProcess@4 
_main ENDP
END