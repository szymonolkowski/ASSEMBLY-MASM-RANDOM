; wczytywanie i wyúwietlanie tekstu wielkimi literami
; (inne znaki siÍ nie zmieniajπ)
.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC ; (dwa znaki podkreúlenia)
extern __read : PROC ; (dwa znaki podkreúlenia)
public _main


.data
	tekst_pocz		db 10, 'ProszÍ napisaÊ jakiú tekst '
					db 'i nacisnac Enter', 10
	koniec_t		db ?
	magazyn			db 80 dup (?)
	nowa_linia		db 10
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
	mov liczba_znakow, eax
	mov ecx, eax
	mov ebx, 0
	ptl:	mov dl, magazyn[ebx] ; pobranie kolejnego znaku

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

	dalej:	inc ebx
			dec ecx
			jnz ptl

	push liczba_znakow
	push OFFSET magazyn
	push 1
	call __write 
	add esp, 12
	push 0
	call _ExitProcess@4
_main ENDP
END