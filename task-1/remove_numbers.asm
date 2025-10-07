%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
   

	;; Your code starts here
	; folosesc ecx drept contor pentru parcurgerea array-ului
	xor ecx, ecx
	; eax va retine cate un element din array
	xor eax, eax
	; ebx pentru testarea puterii lui 2
	xor ebx, ebx
	; pun pe stiva adresa unde voi salva lungimea
	push edx
	; edx este al doilea contor
	; pentru array-ul nou construit
	xor edx, edx
loop:
	; verific daca am parcurs tot array-ul
	cmp ecx, [ebp + 12]
	jge terminat

	; verific paritatea
	mov eax, [esi+ 4 * ecx]
	test eax, 1
	jnz skip

	; verific daca este putere a lui 2
	mov ebx, eax
	dec ebx
	test eax, ebx
	jz skip

	; daca indeplineste conditiile
	; pun inca un element in noul array
	mov [edi + 4 * edx], eax
	inc edx
skip:
	; continui parcurgerea
	inc ecx
	jmp loop
terminat:
	; salvam noua lungime la adresa specificata
	mov eax, edx
	pop edx
	mov [edx], eax
	;; Your code ends here
	

	;; DO NOT MODIFY

	popa
	leave
	ret
	
	;; DO NOT MODIFY
