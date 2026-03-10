.686
.model flat
extern _malloc : PROC
public _convert_to_ARRAY

.data
adres dd 0
dziesiec dd 10
obszar db 255 dup (0)

.code
wczytaj_do_EAX PROC
	; max iloœæ znaków wczytywanej liczby
	push ebx
	push ecx
	push edx
	push esi
	push edi

	
	; bie¿¹ca wartoœæ przekszta³canej liczby przechowywana jest
	; w rejestrze EAX; przyjmujemy 0 jako wartoœæ pocz¹tkow¹
	mov eax, 0
	mov ebx, OFFSET obszar ; adres obszaru ze znakami
	pobieraj_znaki:
		mov cl, [ebx] ; pobranie kolejnej cyfry w kodzie
		; ASCII
		inc ebx ; zwiêkszenie indeksu
		cmp cl,00 ; sprawdzenie czy naciœniêto Enter
		je byl_enter ; skok, gdy naciœniêto Enter
		sub cl, 30H ; zamiana kodu ASCII na wartoœæ cyfry
		movzx ecx, cl ; przechowanie wartoœci cyfry w
		; rejestrze ECX
		; mno¿enie wczeœniej obliczonej wartoœci razy 10
		mul dziesiec
		add eax, ecx ; dodanie ostatnio odczytanej cyfry
		jmp pobieraj_znaki ; skok na pocz¹tek pêtli
	
	byl_enter:
	; wartoœæ binarna wprowadzonej liczby znajduje siê teraz w
	pop edi
	pop esi
	pop edx
	pop ecx
	pop ebx

	ret
wczytaj_do_EAX ENDP
_convert_to_ARRAY PROC
	push ebp
	mov ebp, esp
	push ecx
	push edx
	push ebx
	push esi
	push edi

	mov eax, 254
	shl eax, 2
	push eax
	call _malloc
	add esp, 4

	mov edi, eax
	mov adres, eax

	mov ebx, 0
	mov ecx, 0
	mov esi, [ebp+8]
	mov edx, 0
	ptl:
		mov bl, byte ptr [esi][ecx]
		cmp bl, 00
		je koniec
		cmp bl, 20h
		je next_liczba
		mov obszar[edx], bl
		inc edx
		inc ecx
		jmp ptl
		next_liczba:
			mov obszar[edx+1], 0
			call wczytaj_do_EAX
			mov dword ptr [edi], eax
			add edi, 4
			mov edx, 0
			inc ecx
			jmp ptl



	koniec:
		mov obszar[edx+1], 0
		call wczytaj_do_EAX
		mov dword ptr [edi], eax
		add edi, 4
		mov dword ptr [edi], 0
		mov edx, 0
		mov eax, adres
	pop edi
	pop esi
	pop ebx
	pop edx
	pop ecx
	pop ebp
	ret
_convert_to_ARRAY ENDP
END