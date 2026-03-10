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
magazyn_unicode		dw 80 dup (?)
magazyn_unicode_after_compress		dw 80 dup (?)
liczba_znakow	dd ?
to_replace_pocz dw 'a','k','o', 0
to_replace_kon db ?
to_replace_counter db 0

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
	mov ecx, eax
	mov ebx, 0
	mov edi, 0
ptl_replace:	mov dx, 0
		mov dl, magazyn[ebx] ; pobranie kolejnego znaku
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


	mov eax, 0 ;check na literach to_replace
	mov ebx, 0 ;magazyn unicode iter
	mov ecx, liczba_znakow ; licznik iteracji
	mov edx, 0 ;check na literach magazyn unicode
	mov esi, OFFSET to_replace_pocz ; wskaŸnik na pierwszy element to_replace
	mov edi, 0
	ptl_compress:
		mov dx, magazyn_unicode[ebx*2]
		mov ax, [esi]
		cmp dx, ax
		je checker
		jmp dalej_compress
		checker:
			sub ebx, dword ptr to_replace_counter
			add to_replace_counter, 1
			cmp to_replace_counter, 3
			je przepisanie
			lea esi, [esi+2]
			mov ax, [esi]
			add ebx, dword ptr to_replace_counter
			mov dx, magazyn_unicode[ebx*2]
			cmp dx, ax
			jne dalej_compress_pre
			jmp checker
			przepisanie:
				mov dx, 2615h
				add ebx, 2
				jmp dalej_compress
			dalej_compress_pre:
				sub ebx, dword ptr to_replace_counter
				mov dx, magazyn_unicode[ebx*2]
		
	dalej_compress:
		mov to_replace_counter, 0
		mov esi, OFFSET to_replace_pocz
		mov magazyn_unicode_after_compress[edi*2], dx
		inc edi
		inc ebx
		loop ptl_compress


	push 0
	push OFFSET magazyn_unicode_after_compress
	push OFFSET magazyn_unicode_after_compress
	push 0
	call _MessageBoxW@16 ; 
	push 0
	call _ExitProcess@4 ; zakoñczenie programu
_main ENDP
END