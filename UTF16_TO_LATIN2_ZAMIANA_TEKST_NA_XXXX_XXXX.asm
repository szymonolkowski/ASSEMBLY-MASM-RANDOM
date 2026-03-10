
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC 
public _main


.data
dlugosc_replacement db 9, 0
to_replace db '¯ó³æ', 0
koniec_replace db ?
replacement db 'XXXX-XXXX', 0
tekst_pocz		dw 'A','l','e','k','s', ' ', 017BH,00F3H,0142H,0107H,' ','s','t','o',' ','l','a','t', 'e','k',0
koniec_t		db ?
liczba_znakow dd ?



.code
_main PROC
	; wyœwietlenie przekszta³conego tekstu
	mov liczba_znakow, (OFFSET koniec_t) - (OFFSET tekst_pocz)
; rejestr ECX pe³ni rolê licznika obiegów pêtli
	mov esi, OFFSET tekst_pocz
	mov ecx, liczba_znakow
	mov ebx, 0 ; indeks pocz¹tkowy

ptl:	mov dx, [esi] ; pobranie kolejnego znaku
		cmp dx, 0105H
		je a_ogonek
		cmp dx, 0107H
		je c_kreska
		cmp dx, 0119H
		je e_ogonek
		cmp dx, 0142H
		je l_z_kreska
		cmp dx, 0144H
		je n_kreska
		cmp dx, 00F3H
		je o_kreska
		cmp dx, 015BH
		je s_kreska
		cmp dx, 017AH
		je z_kreska
		cmp dx, 017CH
		je z_kropka

		;big

		cmp dx, 0104H
		je a_ogonek_big
		cmp dx, 0106H
		je c_kreska_big
		cmp dx, 0118H
		je e_ogonek_big
		cmp dx, 0141H
		je l_z_kreska_big
		cmp dx, 0143H
		je n_kreska_big
		cmp dx, 00D3H
		je o_kreska_big
		cmp dx, 015AH
		je s_kreska_big
		cmp dx, 0179H
		je z_kreska_big
		cmp dx, 017BH
		je z_kropka_big

		jmp ending
; odes³anie znaku do pamiêci

		a_ogonek:
				mov dx, 165
				jmp ending
		c_kreska:
				mov dx, 134
				jmp ending
		e_ogonek:
				mov dx, 169
				jmp ending
		l_z_kreska:
				mov dx, 136
				jmp ending
		n_kreska:
				mov dx, 228
				jmp ending
		o_kreska:
				mov dx, 162
				jmp ending
		s_kreska:
				mov dx, 152
				jmp ending
		z_kreska:
				mov dx, 171
				jmp ending
		z_kropka:
				mov dx, 190
				jmp ending

		;big
		a_ogonek_big:
				mov dx, 164
				jmp ending
		c_kreska_big:
				mov dx, 143
				jmp ending
		e_ogonek_big:
				mov dx, 168
				jmp ending
		l_z_kreska_big:
				mov dx, 157
				jmp ending
		n_kreska_big:
				mov dx, 227
				jmp ending
		o_kreska_big:
				mov dx, 224
				jmp ending
		s_kreska_big:
				mov dx, 151
				jmp ending
		z_kreska_big:
				mov dx, 141
				jmp ending
		z_kropka_big:
				mov dx, 189
				jmp ending


		ending:
			mov [esi], dx

add esi, 2
dec ecx
jnz ptl


	; wyœwietlenie przekszta³conego tekstu
	mov liczba_znakow, (OFFSET koniec_replace) - (OFFSET to_replace)
; rejestr ECX pe³ni rolê licznika obiegów pêtli
	mov esi, OFFSET to_replace
	mov ecx, liczba_znakow

ptl_replace:	mov dl, [esi] ; pobranie kolejnego znaku
		cmp dl, 0B9H
		je a_ogonek_replace
		cmp dl, 0E6H
		je c_kreska_replace
		cmp dl, 0EAH
		je e_ogonek_replace
		cmp dl, 0B3H
		je l_z_kreska_replace
		cmp dl, 0F1H
		je n_kreska_replace
		cmp dl, 0F3H
		je o_kreska_replace
		cmp dl, 09CH
		je s_kreska_replace
		cmp dl, 09FH
		je z_kreska_replace
		cmp dl, 0BFH
		je z_kropka_replace

		;big

		cmp dl, 0A5H
		je a_ogonek_big_replace
		cmp dl, 0C6H
		je c_kreska_big_replace
		cmp dl, 0CAH
		je e_ogonek_big_replace
		cmp dl, 0A3H
		je l_z_kreska_big_replace
		cmp dl, 0D1H
		je n_kreska_big_replace
		cmp dl, 0D3H
		je o_kreska_big_replace
		cmp dl, 08CH
		je s_kreska_big_replace
		cmp dl, 08FH
		je z_kreska_big_replace
		cmp dl, 0AFH
		je z_kropka_big_replace

		jmp ending_replace
; odes³anie znaku do pamiêci

		a_ogonek_replace:
				mov dl, 165
				jmp ending_replace
		c_kreska_replace:
				mov dl, 134
				jmp ending_replace
		e_ogonek_replace:
				mov dl, 169
				jmp ending_replace
		l_z_kreska_replace:
				mov dl, 136
				jmp ending_replace
		n_kreska_replace:
				mov dl, 228
				jmp ending_replace
		o_kreska_replace:
				mov dl, 162
				jmp ending_replace
		s_kreska_replace:
				mov dl, 152
				jmp ending_replace
		z_kreska_replace:
				mov dl, 171
				jmp ending_replace
		z_kropka_replace:
				mov dl, 190
				jmp ending_replace

		;big
		a_ogonek_big_replace:
				mov dl, 164
				jmp ending_replace
		c_kreska_big_replace:
				mov dl, 143
				jmp ending_replace
		e_ogonek_big_replace:
				mov dl, 168
				jmp ending_replace
		l_z_kreska_big_replace:
				mov dl, 157
				jmp ending_replace
		n_kreska_big_replace:
				mov dl, 227
				jmp ending_replace
		o_kreska_big_replace:
				mov dl, 224
				jmp ending_replace
		s_kreska_big_replace:
				mov dl, 151
				jmp ending_replace
		z_kreska_big_replace:
				mov dl, 141
				jmp ending_replace
		z_kropka_big_replace:
				mov dl, 189
				jmp ending_replace


		ending_replace:
			mov [esi], dl

inc esi
dec ecx
jnz ptl_replace






	mov esi, OFFSET tekst_pocz
	mov edx, OFFSET to_replace
	mov ecx, (OFFSET koniec_replace) - (OFFSET to_replace)
	mov ebx, (OFFSET koniec_t)-4
	mov eax, 0
	

	ptl_zamiana:
		mov edi, 2
		mov al, [esi]
		cmp al, [edx]
		je sprawdzarka
		jmp next_iter
		sprawdzarka:
			dec ecx
			jz zero_edx
			inc edx
			mov al, [esi+edi]
			add edi, 2
			cmp al, [edx]
			je sprawdzarka
			je next_iter
		zero_edx:
			mov ecx, eax
			mov edx, OFFSET koniec_t
			sub edx, esi
			sub edx, edi
			mov eax, edx
			mov edx, 0
			mov ebx, 2
			div ebx
			mov edx, eax
			mov eax, ecx
			mov ebx, (OFFSET koniec_t)-4
			mov ecx, ebx
			add edx, 2
			jmp zamierniarka
		zamierniarka:
			dec edx
			jz new_koniec
			mov al, [ebx]
			mov [ebx+10], al
			lea ebx, [ebx-2]
			jmp zamierniarka
		new_koniec:
			mov ebx, ecx
			add ebx, 8
			mov edx, OFFSET replacement
			jmp xarka
		xarka:
			mov cl, [edx]
			mov [esi], cl
			add esi, 2
			add edx, 1
			sub dlugosc_replacement, 1
			jz next_iter
			jmp xarka



	next_iter:
		mov ecx, (OFFSET koniec_replace) - (OFFSET to_replace)
		mov edx, OFFSET to_replace
		add esi, 2
		cmp esi, OFFSET koniec_t
		jb ptl_zamiana
		
	 mov ecx,(OFFSET koniec_t) - (OFFSET tekst_pocz)
	 add ecx, 200
	 push ecx
	 push OFFSET tekst_pocz
	 push 1
	 call __write ; wyœwietlenie przekszta³conego
	 add esp, 12 ; usuniecie parametrów ze stosu
	 push 0

	call _ExitProcess@4 ; zakoñczenie programu
_main ENDP
END