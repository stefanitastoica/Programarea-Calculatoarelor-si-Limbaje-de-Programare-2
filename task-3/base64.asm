%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
	fmt db "%d", 10, 0

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov ebp, esp
	pusha

	mov esi, [ebp + 8] ; source array
	mov ebx, [ebp + 12] ; n
	mov edi, [ebp + 16] ; dest array
	mov edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY


	; -- Your code starts here --
	xor eax, eax
	xor ecx, ecx
	push edx
	xor edx, edx
	push ebx
loop:
	pop ebx
	cmp ecx, ebx
	jge terminat
	push ebx
	; eliberez si pe ebx
	xor ebx, ebx
	
	; lucrez pe grupuri de 3 bytes
	; incrementez contorul cu 3
	; apoi completez registrul in ordine inversa
	add ecx, 3
	mov al, byte [esi + ecx - 3] ; primul byte

	shl eax, 8
	mov al, byte [esi + ecx - 2] ; al doilea byte

	shl eax, 8
	mov al, byte [esi + ecx - 1] ; al treilea byte

	; acum folosesc grupuri de biti de la dreapta la stanga
	; pentru ca am stocat initial invers bitii, acum voi avea ordinea corecta
	
	; voi repeta urmatoarele operatii de 4 ori
	; o data pentru fiecare grup
	
	; pun ultimii 6 biti in alt registru
	mov ebx, eax
	shr ebx, 18
	and ebx, 0x3F
	; scot ultimii 6 biti din eax
	; eliberez ecx pentru a-i folosi ultimul byte
	push ecx
	; folosesc caracterul corespunzator din alphabet
	mov cl, [alphabet + ebx]
	mov byte [edi + edx], cl
	; ecx primeste valoarea de dinainte de prelucrari
	pop ecx
	; incrementez lungimea pentru sirul codificat
	inc edx
	
	
	mov ebx, eax
	; decalez cu 6 biti mai putin
	shr ebx, 12
	and ebx, 0x3F
	push ecx
	mov cl, [alphabet + ebx]
	mov byte [edi + edx], cl
	pop ecx
	inc edx

	
	mov ebx, eax
	; decalez cu 6 biti mai putin
	shr ebx, 6
	and ebx, 0x3F
	push ecx
	mov cl, [alphabet + ebx]
	mov byte [edi + edx], cl
	pop ecx
	inc edx

	
	mov ebx, eax
	; nu mai e nevoie de decalaj
	and ebx, 0x3F
	push ecx
	mov cl, [alphabet + ebx]
	mov byte [edi + edx], cl
	pop ecx
	inc edx

	jmp loop
terminat:
	; iau adresa la care trebuie retinuta lungimea din stiva
	mov eax, edx
	pop edx
	; pun lungimea la adresa corespunzatoare
	mov [edx], eax
	; -- Your code ends here --


	;; DO NOT MODIFY

	popa
	leave
	ret

	;; DO NOT MODIFY