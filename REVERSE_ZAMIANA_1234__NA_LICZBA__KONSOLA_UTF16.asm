; wczytywanie i wyœwietlanie tekstu wielkimi literami
; (inne znaki siê nie zmieniaj¹)
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC ; (dwa znaki podkreœlenia)
extern __read : PROC ; (dwa znaki podkreœlenia)
extern _MessageBoxW@16 : PROC
public _main


.data
	tekst_pocz		db 10, 'Proszê napisaæ jakiœ tekst '
					db 'i nacisnac Enter', 10
	koniec_t		db ?
	magazyn			db 80 dup (?)
	magazyn_2			db 80 dup (?)
	nowa_linia		db 10
	liczba_znakow	dd ?
	magazyn_unicode dw 80 dup (?)
	to_replace db 'liczba'

.code
_main PROC
	; wyœwietlenie tekstu informacyjnego
	; liczba znaków tekstu
	mov ecx,(OFFSET koniec_t) - (OFFSET tekst_pocz)
	push ecx
	push OFFSET tekst_pocz ; adres tekstu
	push 1 ; nr urz¹dzenia (tu: ekran - nr 1)
	call __write ; wyœwietlenie tekstu pocz¹tkowego
	add esp, 12 ; usuniecie parametrów ze stosu
	; czytanie wiersza z klawiatury
	push 80 ; maksymalna liczba znaków
	push OFFSET magazyn
	push 0 ; nr urz¹dzenia (tu: klawiatura - nr 0)
	call __read ; czytanie znaków z klawiatury
	add esp, 12 ; usuniecie parametrów ze stosu

	mov liczba_znakow, eax
	; rejestr ECX pe³ni rolê licznika obiegów pêtli
	mov edx, 0
	mov ecx, 2
	mov esi, eax
	div ecx
	mov ecx, eax
	mov edx, 0

	mov ebx, 0 ; indeks pocz¹tkowy
	ptl:	mov dl, magazyn[ebx] ; pobranie kolejnego znaku
			xchg dl, magazyn[ebx+esi-2]
			mov magazyn[ebx], dl
	inc ebx ; inkrementacja indeksu
	sub esi, 2
	loop ptl ; sterowanie pêtl¹

	mov ecx, liczba_znakow
	mov edx, 0
	mov ebx, 0
	mov edi,0
	mov esi, OFFSET to_replace
	ptl_slowa:
		mov dl, magazyn[ebx]
		cmp dl, '1'
		je dwa
		jmp dalej_slowa
		dwa:
		mov eax, ebx
		inc eax
		mov dl, magazyn[eax]
		cmp dl, '2'
		je trzy
		jmp dalej_slowa
		trzy:
		inc eax
		mov dl, magazyn[eax]
		cmp dl, '3'
		je cztery
		jmp dalej_slowa
		cztery:
		inc eax
		mov dl, magazyn[eax]
		mov ebx, eax ;przenieœæ
		cmp dl, '4'
		je change
		jmp dalej_slowa
		change:
			mov dl, [esi]
			cmp dl, 0
			je dalej_slowa_pre
			mov magazyn_2[edi], dl
			lea esi, [esi+1]
			inc edi
			jmp change
			dalej_slowa_pre:
			inc ebx
			mov dl, magazyn[ebx]
			
	dalej_slowa:
		mov esi, OFFSET to_replace
		mov magazyn_2[edi], dl
		inc edi
		inc ebx
		dec ecx
		jnz ptl_slowa


	mov eax, 0
	mov ebx, 0
	mov ecx, 0
	mov esi, 0
	mov edx, 0

; rejestr ECX pe³ni rolê licznika obiegów pêtli
	mov ecx, edi
	mov ebx, 0
	mov edi, 0
ptl_replace:	mov dx, 0
		mov dl, magazyn_2[ebx] ; pobranie kolejnego znaku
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

	call _MessageBoxW@16
	push 0
	call _ExitProcess@4 ; zakoñczenie programu
_main ENDP
END
