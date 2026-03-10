.686
.model flat
public _dodaj
.data
tablica dd 0
adres_pierwszego dd 0
litera dw 0
first db 0

.code
_dodaj PROC
	push ebp
	mov ebp, esp
	push ebx
	push ecx
	push edx
	push esi
	push edi

	mov ebx, [ebp+8] ;adres tablicy z pierwsza liczba
	mov tablica, ebx
	mov ebx, [ebp+16] ; cyfra do dodania
	mov litera, bx
	mov ebx, 0
	mov edx, 0
	mov ecx, 0
	mov esi, 0
	mov edi, tablica
	ptl:
		mov dx, word ptr [edi+ebx*2]
		cmp dx, 0
		je koniec
		cmp dx, litera
		je write_addres
		inc ebx
		jmp ptl
		write_addres:
			inc ecx
			cmp adres_pierwszego, 0
			jne ending
			mov esi, tablica
			add esi, ebx
			add esi, ebx
			mov adres_pierwszego, esi
			ending:
				inc ebx
				jmp ptl
		

koniec:
	mov eax, ecx
	mov edx, adres_pierwszego
	mov [ebp+12], edx

	pop edi
	pop esi
	pop edx
	pop ecx
	pop ebx
	pop ebp
	ret
_dodaj ENDP
END