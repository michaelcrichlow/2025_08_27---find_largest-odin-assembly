package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(find_largest([]u8{1, 5, 9, 3, 7}))
    print(find_largest([]u8{1, 12, 5}))
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      84 ns
// Average Time in Optimized Build:  21 ns
find_largest :: proc "contextless" (l: []u8) -> u8 {
    max_value : u8 = l[0]
    for val in l {
        if val > max_value {
            max_value =  val
        }
    }
    return max_value
}

/*
test.find_largest:
    sub     rsp, 72                      ; Allocate 72 bytes of stack space

    mov     QWORD PTR [rsp + 8], rsi     ; Save 2nd argument (rsi) to stack
    mov     QWORD PTR [rsp + 16], rdi    ; Save 1st argument (rdi) to stack

    mov     r9, QWORD PTR [rsp + 8]      ; Load saved rsi into r9
    mov     rax, QWORD PTR [rsp + 16]    ; Load saved rdi into rax

    mov     QWORD PTR [rsp + 56], rax    ; Store rdi (array pointer) at offset 56
    mov     QWORD PTR [rsp + 64], r9     ; Store rsi (length) at offset 64

    mov     edi, OFFSET FLAT:.Lcsbs$1    ; Load error label address into edi
    xor     eax, eax                     ; Clear eax
    mov     r8d, eax                     ; Set r8d to 0
    mov     esi, 17                      ; Set esi to 17
    mov     edx, 11                      ; Set edx to 11
    mov     ecx, 24                      ; Set ecx to 24
    call    runtime.bounds_check_error   ; Call bounds check error handler

    mov     rcx, QWORD PTR [rsp + 16]    ; Reload array pointer into rcx
    mov     rax, QWORD PTR [rsp + 8]     ; Reload length into rax

    mov     cl, BYTE PTR [rcx]           ; Load first byte of array into cl
    mov     BYTE PTR [rsp + 55], cl      ; Store initial max value at offset 55

    mov     QWORD PTR [rsp + 40], rax    ; Store length at offset 40
    mov     QWORD PTR [rsp + 32], -1     ; Initialize index to -1

.LBB9_2:
    mov     rax, QWORD PTR [rsp + 32]    ; Load index
    add     rax, 1                       ; Increment index
    mov     QWORD PTR [rsp + 32], rax    ; Store updated index

    cmp     rax, QWORD PTR [rsp + 40]    ; Compare index with length
    jge     .LBB9_6                      ; If index >= length, exit loop

    mov     rax, QWORD PTR [rsp + 16]    ; Load array pointer
    mov     rcx, QWORD PTR [rsp + 32]    ; Load current index
    mov     al, BYTE PTR [rax + rcx]     ; Load byte at array[index] into al
    mov     BYTE PTR [rsp + 31], al      ; Store current value at offset 31

    mov     al, BYTE PTR [rsp + 31]      ; Load current value into al
    cmp     al, BYTE PTR [rsp + 55]      ; Compare with current max
    seta    al                           ; Set al to 1 if current > max
    and     al, 1                        ; Mask to 0 or 1
    cmp     al, 0                        ; Check if greater
    je      .LBB9_5                      ; If not greater, skip update

    mov     al, BYTE PTR [rsp + 31]      ; Load current value
    mov     BYTE PTR [rsp + 55], al      ; Update max value

.LBB9_5:
    jmp     .LBB9_2                      ; Repeat loop

.LBB9_6:
    mov     al, BYTE PTR [rsp + 55]      ; Load final max value into al
    add     rsp, 72                      ; Restore stack pointer
    ret                                  ; Return

*/
