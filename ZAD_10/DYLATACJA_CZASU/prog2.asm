.686
.XMM
.model flat
public _dylatacja_czasu
.data
	delta_t_zero dd 0
	predkosc dd 0.0
	adres_res dd 0
	c_speed dq 3.0
	c_speed_e dd 100000000.0

.code
_dylatacja_czasu PROC
	push ebp
	mov ebp, esp
	push ebx
	push ecx
	push edx
	push esi
	
	mov eax, [ebp+8]
	mov delta_t_zero, eax
	mov eax, [ebp+12]
	mov predkosc, eax

	;predkosc ^2 :a
	;predkosc œwiat³a ^2 3,00 * 10^8 :b
	;a/b
	;push 1
	;st(0)-st(1)
	;sqrt(st(0))

	;push delta
	;div st(0)/st(1)
	finit
	fild dword ptr delta_t_zero
	fld1
	fld dword ptr predkosc
	fmul st(0), st(0)
	fld qword ptr c_speed
	fmul dword ptr [c_speed_e]
	fmul st(0), st(0)
	fdivp st(1), st(0)
	fsubp st(1), st(0)
	fsqrt
	fdivp st(1), st(0)

	


	pop esi
	pop edx
	pop ecx
	pop ebx
	pop ebp
	ret
_dylatacja_czasu ENDP
END