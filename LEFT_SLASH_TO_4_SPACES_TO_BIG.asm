; wczytywanie i wyúwietlanie tekstu wielkimi literami
; (inne znaki siÍ nie zmieniajπ)
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC ; (dwa znaki podkreúlenia)
extern __read : PROC ; (dwa znaki podkreúlenia)
public _main


.data
tekst_pocz	db 10, 'ProszÍ napisaÊ jakiú tekst '
			db 'i nacisnac Enter', 10
koniec_t	db ?
magazyn		db 80 dup (?)
magazyn_spacja		db 80 dup (?)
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
	; funkcja read wpisuje do rejestru EAX liczbÍ wprowadzonych znakÛw
	mov liczba_znakow, eax
	; rejestr ECX pe≥ni rolÍ licznika obiegÛw pÍtli
	mov ecx, eax
	mov ebx, 0 ; indeks poczπtkowy
ptl: mov dl, magazyn[ebx] ; pobranie kolejnego znaku

 cmp dl, 165 ;literka π
 je li1 ;skocz gdy jest rÛwnπ π

 cmp dl, 169 ;literka Í
 je li2 ;skocz gdy jest rÛwnπ Í

 cmp dl, 162 ;literka Û
 je li3 ;skocz gdy jest rÛwnπ Û

 cmp dl, 190 ;literka ø
 je li4 ;skocz gdy jest rÛwnπ ø

 cmp dl, 171 ;literka ü
 je li5 ;skocz gdy jest rÛwnπ ü

 cmp dl, 136 ;literka ≥
 je li6 ;skocz gdy jest rÛwnπ ≥

 cmp dl, 228 ;literka Ò
 je li7 ;skocz gdy jest rÛwnπ Ò

 cmp dl, 152 ;literka ú
 je li8 ;skocz gdy jest rÛwnπ ú

 cmp dl, 134 ;literka Ê
 je li9 ;skocz gdy jest rÛwnπ Ê

 cmp dl, 'a'
 jb dalej ; skok, gdy znak nie wymaga zamiany

 cmp dl, 'z'
 ja dalej ; skok, gdy znak nie wymaga zamiany

 sub dl, 20H ; zamiana na wielkie litery

; odes≥anie znaku do pamiÍci
 mov magazyn[ebx], dl
 jmp dalej

li1: mov magazyn[ebx], 164;zamiana na duøe • 
jmp dalej
li2: mov magazyn[ebx], 168 ;zamiana na duøe  
jmp dalej
li3: mov magazyn[ebx], 224 ;zamiana na duøe ”
jmp dalej
li4: mov magazyn[ebx], 189 ;zamiana na duøe Ø
jmp dalej
li5: mov magazyn[ebx], 141 ;zamiana na duøe è
jmp dalej
li6: mov magazyn[ebx], 157 ;zamiana na duøe £
jmp dalej
li7: mov magazyn[ebx], 227 ;zamiana na duøe —
jmp dalej
li8: mov magazyn[ebx], 151 ;zamiana na duøe å
jmp dalej
li9: mov magazyn[ebx], 143 ;zamiana na duøe ∆

dalej: inc ebx ; inkrementacja indeksu
 dec ecx
 jnz ptl

	mov ecx, liczba_znakow
	mov ebx, 0
	mov edx, 0
	mov edi, 0
	ptl_spacje:
		mov eax, 4
		mov esi, 0
		mov dl, magazyn[ebx]
		cmp dl, '\'
		je kalkulator
		jmp dalej_spacje
		kalkulator:
			inc esi
			mov dl, magazyn[ebx+esi]
			cmp dl, '\'
			je kalkulator
			jmp kolejny_etap
				kolejny_etap:
				mov magazyn_spacja[edi], ' '
				inc edi
				dec eax
				jnz kolejny_etap
				jmp korekcja_ebx
					korekcja_ebx:
						add ebx, esi
		
		
	dalej_spacje:
		mov magazyn_spacja[edi], dl
		inc edi
		inc ebx
		loop ptl_spacje

	mov eax, liczba_znakow
	add eax, 100
	push eax
	push OFFSET magazyn_spacja
	push 1
	call __write ; 
	add esp, 12 ; usuniecie parametrÛw ze stosu
	push 0
	call _ExitProcess@4 ; zakoÒczenie programu
_main ENDP
END