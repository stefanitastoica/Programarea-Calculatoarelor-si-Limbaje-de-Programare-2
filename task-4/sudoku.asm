%include "../include/io.mac"

%define ROW_SIZE 9
extern printf
global check_row
global check_column
global check_box
; you can declare any helper variables in .data or .bss
section .data
; vector de frecventa cu 10 elemente
; nu folosim niciodata primul element
; acesta e destinat lui 0, care e numar invalid
visited times 10 db 0

section .text


; int check_row(char* sudoku, int row);
check_row:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int row 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor eax, eax
    xor ecx, ecx
    xor ebx, ebx
    

    mov ecx, edx
    ; inmultesc cu 9 pentru adresa de inceput a fiecarui rand
    imul ecx, ROW_SIZE
    ; completez vectorul de frecventa
visit:
    ; elementul
    movzx eax, byte [esi + ecx]
    
    ; verific daca este un numar valid
    ; cuprins intre 1 si 9
    cmp eax, 0
    jle skip
    cmp eax, 9
    jg skip

    ; incrementez frecventa
    inc byte [visited + eax]
    inc ecx
    inc ebx
    ; trec la urmatorul element
    cmp ebx, 9
    jl visit


    xor edx, edx
    ; contor pentru a parcurge vectorul de frecventa
    mov ebx, 1
    ; setez flag-ul ca fiind valid
    mov eax, 1


loop_visit:
    ; daca am parcurs tot vectorul de frecventa sar la final
    cmp ebx, 9
    jg terminat
    
    ; verific frecventa, daca nu este 1, randul este gresit
    xor edx, edx
    mov dl, [visited + ebx]
    cmp dl, 1
    jne skip

    inc ebx
    jmp loop_visit
    
skip:
    ; flag-ul pentru randuri gresite
    mov eax, 2
terminat:
    ; golesc array-ul visited
    xor ecx, ecx
empty_array:
    ; array-ul are 10 elemente, dar primul este constant 0
    mov byte [visited + ecx], 0
    inc ecx
    cmp ecx, 10
    jne empty_array
    
    
    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this row is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_row:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY

; int check_column(char* sudoku, int column);
check_column:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int column 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    
    
    xor eax, eax
    xor ecx, ecx
    xor ebx, ebx
    

    mov ecx, edx
    ; contorul ecx va lua valori din 9 in 9
    ; completez vectorul de frecventa
col_visit:
    ; elementul
    movzx eax, byte [esi + ecx]
    
    ; verific daca este un numar valid
    ; cuprins intre 1 si 9
    cmp eax, 0
    jle col_skip
    cmp eax, 9
    jg col_skip

    ; incrementez frecventa
    inc byte [visited + eax]
    add ecx, ROW_SIZE
    inc ebx
    ; trec la urmatorul element
    cmp ebx, 9
    jl col_visit


    xor edx, edx
    ; contor pentru a parcurge vectorul de frecventa
    mov ebx, 1
    ; setez flag-ul ca fiind valid
    mov eax, 1


col_loop_visit:
    ; daca am parcurs tot vectorul de frecventa sar la final
    cmp ebx, 9
    jg col_terminat
    
    ; verific frecventa, daca nu este 1, randul este gresit
    xor edx, edx
    mov dl, [visited + ebx]
    cmp dl, 1
    jne col_skip

    inc ebx
    jmp col_loop_visit
    
col_skip:
    ; flag-ul pentru randuri gresite
    mov eax, 2
col_terminat:
    ; golesc array-ul visited
    xor ecx, ecx
col_empty_array:
    ; array-ul are 10 elemente, dar primul este constant 0
    mov byte [visited + ecx], 0
    inc ecx
    cmp ecx, 10
    jne col_empty_array
    


    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this column is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_column:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY


; int check_box(char* sudoku, int box);
check_box:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int box 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor eax, eax
    xor ecx, ecx
    xor ebx, ebx
    
    ; deduc formule separate pentru fiecare rand de casute (1-3)
    cmp edx, 3
    jl box_first

    cmp edx, 6
    jl box_second

    cmp edx, 9
    jl box_third
    
    ; deduc pozitia in vector a elementului din coltul din stanga casutei
    
    ; de fiecare data aflu doar pentru prima coloana
    ; adica casutele 0, 3, 6


    ; pentru primele 3 casute: 0, 3, 6
box_first:
    imul edx, 3
    jmp ready
    
    ; pentru al doilea rand de casute: 27, 30, 33
box_second:
    sub edx, 3
    imul edx, 3
    add edx, 27
    jmp ready

    ; al treilea rand: 54, 57, 60
box_third:
    sub edx, 6
    imul edx, 3
    add edx, 54
    jmp ready

ready:
    mov ecx, edx


box_visit:
    ; voi face 3 iteratii incepand cu elementele de pe prima coloana
    ; pun pe stiva valoarea indicelui pentru a incepe mereu de la prima coloana
    push ecx
    ; prin adaugarea lui ebx verific urmatoarea coloana a casutei
    add ecx, ebx

    ; fac aceeasi operatie de 3 ori pentru cele 3 randuri ale casutei
    ; elementul
    movzx eax, byte [esi + ecx]
    
    ; verific daca este un numar valid
    ; cuprins intre 1 si 9
    cmp eax, 0
    jle box_skip
    cmp eax, 9
    jg box_skip
    ; incrementez frecventa
    inc byte [visited + eax]
    
    ; trec pe urmatoarea linie
    add ecx, ROW_SIZE
    movzx eax, byte [esi + ecx]
    
    ; verific daca este un numar valid
    ; cuprins intre 1 si 9
    cmp eax, 0
    jle box_skip
    cmp eax, 9
    jg box_skip
    ; incrementez frecventa
    inc byte [visited + eax]

    add ecx, ROW_SIZE
    movzx eax, byte [esi + ecx]
    
    ; verific daca este un numar valid
    ; cuprins intre 1 si 9
    cmp eax, 0
    jle box_skip
    cmp eax, 9
    jg box_skip
    ; incrementez frecventa
    inc byte [visited + eax]

    pop ecx
    inc ebx
    ; trec la urmatorul element
    cmp ebx, 3
    jl box_visit


    xor edx, edx
    ; contor pentru a parcurge vectorul de frecventa
    xor ebx, ebx
    mov ebx, 1
    ; setez flag-ul ca fiind valid
    mov eax, 1


box_loop_visit:
    ; daca am parcurs tot vectorul de frecventa sar la final
    cmp ebx, 9
    jg box_terminat
    
    ; verific frecventa, daca nu este 1, randul este gresit
    xor edx, edx
    mov dl, [visited + ebx]
    cmp dl, 1
    jne box_skip_1

    inc ebx
    jmp box_loop_visit
    ;jmp box_terminat
box_skip:
    ; flag-ul pentru randuri gresite
    pop ecx
    
    mov eax, 2
box_skip_1:
    mov eax, 2
box_terminat:
    ; golesc array-ul visited
    xor ebx, ebx
    xor ecx, ecx
    
box_empty_array:
    ; array-ul are 10 elemente, dar primul este constant 0
    mov byte [visited + ecx], 0
    inc ecx
    cmp ecx, 10
    jne box_empty_array
    






    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this box is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_box:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY
