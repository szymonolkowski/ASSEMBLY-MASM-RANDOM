;Autor: Szymon Olkowski
;Index_Autora: 203473
;Grupa: 4B Informatyka 3 SEM
;Termin: 28.10.2025
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC ; (dwa znaki podkreœlenia)
extern __read : PROC ; (dwa znaki podkreœlenia)
extern _MessageBoxW@16 : PROC
public _main


.data
tekst_pocz	db 10, 'Proszê napisaæ jakiœ tekst '
			db 'i nacisnac Enter', 10
koniec_t	db ?
magazyn		db 80 dup (?)
magazyn_star db 80 dup (?)
magazyn_unicode		dw 80 dup (?)

liczba_znakow	dd ?

.code
_main PROC
	mov ecx,(OFFSET koniec_t) - (OFFSET tekst_pocz)
	push ecx
	push OFFSET tekst_pocz 
	push 1 
	call __write 
	add esp, 12 
	push 80 
	push OFFSET magazyn
	push 0 
	call __read 
	add esp, 12 
	; funkcja read wpisuje do rejestru EAX liczbê wprowadzonych znaków
	mov liczba_znakow, eax
	
	mov ebx, 0
	mov ecx, 0
	mov edx, 0
	mov esi, 0
	mov edi, 0
	ptl:
		mov dl, magazyn[ebx]
		cmp dl, ' '
		je ebx_inc
		cmp dl, 10
		je ebx_inc
		inc ecx
		jmp dalej 
			ebx_inc:
				cmp ecx, 3
				jbe pre_dalej
				sub edi, ecx
					podmien:
						mov magazyn_star[edi], '*'
						inc edi
						dec ecx
						jnz podmien
						pre_dalej:
						mov ecx, 0


	dalej:
		mov magazyn_star[edi], dl
		inc edi
		inc ebx
		dec eax
		jnz ptl

		push liczba_znakow
		push OFFSET magazyn_star
		push 1
		call __Write
		add esp, 12
		push 0

		mov ecx, liczba_znakow
	mov ebx, 0
	mov edi, 0

ptl_replace:	mov dx, 0
		mov dl, magazyn_star[ebx] ; pobranie kolejnego znaku
		cmp dl, 165
		je a_ogonek_replace
		cmp dl, 134
		je c_kreska_replace
		cmp dl, 169
		je e_ogonek_replace
		cmp dl, 136
		je l_z_kreska_replace
		cmp dl, 228
		je n_kreska_replace
		cmp dl, 162
		je o_kreska_replace
		cmp dl, 152
		je s_kreska_replace
		cmp dl, 171
		je z_kreska_replace
		cmp dl, 190
		je z_kropka_replace

		;big

		cmp dl, 164
		je a_ogonek_big_replace
		cmp dl, 143
		je c_kreska_big_replace
		cmp dl, 168
		je e_ogonek_big_replace
		cmp dl, 157
		je l_z_kreska_big_replace
		cmp dl, 227
		je n_kreska_big_replace
		cmp dl, 224
		je o_kreska_big_replace
		cmp dl, 151
		je s_kreska_big_replace
		cmp dl, 141
		je z_kreska_big_replace
		cmp dl, 189
		je z_kropka_big_replace

		jmp ending_replace
; odes³anie znaku do pamiêci

		a_ogonek_replace:
				mov dx, 0105H
				jmp ending_replace
		c_kreska_replace:
				mov dx, 0107H
				jmp ending_replace
		e_ogonek_replace:
				mov dx, 0119H
				jmp ending_replace
		l_z_kreska_replace:
				mov dx, 0142H
				jmp ending_replace
		n_kreska_replace:
				mov dx, 0144H
				jmp ending_replace
		o_kreska_replace:
				mov dx, 00F3H
				jmp ending_replace
		s_kreska_replace:
				mov dx, 015BH
				jmp ending_replace
		z_kreska_replace:
				mov dx, 017AH
				jmp ending_replace
		z_kropka_replace:
				mov dx, 017CH
				jmp ending_replace

		;big
		a_ogonek_big_replace:
				mov dx, 0104H
				jmp ending_replace
		c_kreska_big_replace:
				mov dx, 0106H
				jmp ending_replace
		e_ogonek_big_replace:
				mov dx, 0118H
				jmp ending_replace
		l_z_kreska_big_replace:
				mov dx, 0141H
				jmp ending_replace
		n_kreska_big_replace:
				mov dx, 0143H
				jmp ending_replace
		o_kreska_big_replace:
				mov dx, 00D3H
				jmp ending_replace
		s_kreska_big_replace:
				mov dx, 015AH
				jmp ending_replace
		z_kreska_big_replace:
				mov dx, 0179H
				jmp ending_replace
		z_kropka_big_replace:
				mov dx, 017BH
				jmp ending_replace
			


ending_replace:	
	mov magazyn_unicode[ebx*2], dx
	inc ebx
	dec ecx
	jnz ptl_replace




	push 0
	push OFFSET magazyn_unicode
	push OFFSET magazyn_unicode
	push 0
	call _MessageBoxW@16 ; 
	push 0

	

	call _ExitProcess@4 ; zakoñczenie programu
_main ENDP
END