
; wczytywanie i wyświetlanie tekstu wielkimi literami
; (inne znaki się nie zmieniają)
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC ; (dwa znaki podkreślenia)
extern __read : PROC ; (dwa znaki podkreślenia)
extern _MessageBoxA@16 : PROC
extern _MessageBoxW@16 : PROC
public _main

.data
tekst_pocz		db 10, 'Proszę napisać jakiś tekst '
				db 'i nacisnac Enter', 10
koniec_t		db ?
magazyn			db 80 dup (?)
magazyn_Unicode	dw 80 dup (?)
nowa_linia		db 10
liczba_znakow	dd ?


.code
_main	PROC

; wyświetlenie tekstu informacyjnego

; liczba znaków tekstu

	 mov ecx,(OFFSET koniec_t) - (OFFSET tekst_pocz)
	 push ecx

	 push OFFSET tekst_pocz ; adres tekstu
	 push 1 ; nr urządzenia (tu: ekran - nr 1)
	 call __write ; wyświetlenie tekstu początkowego

	 add esp, 12 ; usuniecie parametrów ze stosu

; czytanie wiersza z klawiatury
	push 80 ; maksymalna liczba znaków
	push OFFSET magazyn
	push 0 ; nr urządzenia (tu: klawiatura - nr 0)
	call __read ; czytanie znaków z klawiatury
	add esp, 12 ; usuniecie parametrów ze stosu
; kody ASCII napisanego tekstu zostały wprowadzone
; do obszaru 'magazyn'
; funkcja read wpisuje do rejestru EAX liczbę
; wprowadzonych znaków
	mov liczba_znakow, eax
; rejestr ECX pełni rolę licznika obiegów pętli
	mov ecx, eax
	mov ebx, 0 ; indeks początkowy

ptl:	mov dl, magazyn[ebx] ; pobranie kolejnego znaku
		cmp dl, 165
		je a_ogonek
		cmp dl, 134
		je c_kreska
		cmp dl, 169
		je e_ogonek
		cmp dl, 136
		je l_z_kreska
		cmp dl, 228
		je n_kreska
		cmp dl, 162
		je o_kreska
		cmp dl, 152
		je s_kreska
		cmp dl, 171
		je z_kropka
		cmp dl, 190
		je z_kreska
		cmp dl, 'a' 
		jb dalej ; skok, gdy znak nie wymaga zamiany
		cmp dl, 'z'
		ja dalej ; skok, gdy znak nie wymaga zamiany
		sub dl, 20H ; zamiana na wielkie litery
		jmp ending
; odesłanie znaku do pamięci

		a_ogonek:
				mov dl, 165
				jmp ending

		c_kreska:
				mov dl, 198
				jmp ending
		e_ogonek:
				mov dl, 202
				jmp ending
		l_z_kreska:
				mov dl, 163
				jmp ending
		n_kreska:
				mov dl, 209
				jmp ending
		o_kreska:
				mov dl, 211
				jmp ending
		s_kreska:
				mov dl, 140
				jmp ending
		z_kropka:
				mov dl, 143
				jmp ending
		z_kreska:
				mov dl, 175
				jmp ending
		ending:
			mov magazyn[ebx], dl

dalej:	inc ebx ; inkrementacja indeksu
		dec ecx
		jnz ptl


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;Unicode ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


	mov ecx, eax
	mov ebx, 0 ; indeks początkowy
	mov eax, 0

ptl_uni:	mov dl, magazyn[ebx] ; pobranie kolejnego znaku
		cmp dl, 165
		je a_ogonek_uni
		cmp dl, 198
		je c_kreska_uni
		cmp dl, 202
		je e_ogonek_uni
		cmp dl, 163
		je l_z_kreska_uni
		cmp dl, 209
		je n_kreska_uni
		cmp dl, 211
		je o_kreska_uni
		cmp dl, 140
		je s_kreska_uni
		cmp dl, 143
		je z_kropka_uni
		cmp dl, 175
		je z_kreska_uni
		mov dh, 0
		jmp ending_uni
; odesłanie znaku do pamięci

		a_ogonek_uni:
				mov dx, 0104h
				jmp ending_uni

		c_kreska_uni:
				mov dx, 0106h
				jmp ending_uni
		e_ogonek_uni:
				mov dx, 0118h
				jmp ending_uni
		l_z_kreska_uni:
				mov dx, 0141h
				jmp ending_uni
		n_kreska_uni:
				mov dx, 0143h
				jmp ending_uni
		o_kreska_uni:
				mov dx, 00D3h
				jmp ending_uni
		s_kreska_uni:
				mov dx, 015Ah
				jmp ending_uni
		z_kropka_uni:
				mov dx, 017Bh
				jmp ending_uni
		z_kreska_uni:
				mov dx, 0179h
				jmp ending_uni
		ending_uni:
			mov magazyn_Unicode[eax], dx

inc ebx ; inkrementacja indeksu
add eax, 2
dec ecx
jnz ptl_uni


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



; wyświetlenie przekształconego tekstu
		push 0
		push OFFSET magazyn
		push OFFSET magazyn
		push 0
		call _MessageBoxA@16

		push 0 ; stala MB_OK
		; adres obszaru zawierającego tytuł
		 push OFFSET magazyn_Unicode
		; adres obszaru zawierającego tekst
		 push OFFSET magazyn_Unicode
		 push 0 ; NULL
		 call _MessageBoxW@16


		;call __write ; wyświetlenie przekształconego tekstu

		;add esp, 12 ; usuniecie parametrów ze stosu

		push 0
		call _ExitProcess@4 ; zakończenie programu
_main ENDP

END
