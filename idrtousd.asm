default rel
global main

extern printf
extern scanf

section .data
    judul db "===== KONVERSI MATA UANG =====", 10, 0

    menu db 10, "PILIH MENU:", 10
    menu1 db "1. IDR to USD", 10
    menu2 db "2. USD to IDR", 10
    pilih_menu db "Masukkan pilihan: ", 0

    pesan_idr db "Masukkan jumlah Rupiah: ", 0
    pesan_usd db "Masukkan jumlah Dollar: ", 0

    hasil_usd db "Hasil dalam USD: %.2f", 10, 0
    hasil_idr db "Hasil dalam IDR: %.2f", 10, 0

    salah db "Pilihan tidak valid!", 10, 0

    format_int db "%d", 0
    format_double db "%lf", 0

    kurs dq 18059.0

section .bss
    pilihan resd 1
    jumlah resq 1

section .text

main:
    push rbp
    mov rbp, rsp
    sub rsp, 32

    lea rcx, [judul]
    call printf

    lea rcx, [menu]
    call printf

    lea rcx, [menu1]
    call printf

    lea rcx, [menu2]
    call printf

    lea rcx, [pilih_menu]
    call printf

    lea rcx, [format_int]
    lea rdx, [pilihan]
    call scanf

    cmp dword [pilihan], 1
    je idr_ke_usd

    cmp dword [pilihan], 2
    je usd_ke_idr

    lea rcx, [salah]
    call printf
    jmp selesai


idr_ke_usd:
    lea rcx, [pesan_idr]
    call printf

    lea rcx, [format_double]
    lea rdx, [jumlah]
    call scanf

    movsd xmm0, [jumlah]
    divsd xmm0, [kurs]

    lea rcx, [hasil_usd]
    movq rdx, xmm0
    call printf

    jmp selesai


usd_ke_idr:
    lea rcx, [pesan_usd]
    call printf

    lea rcx, [format_double]
    lea rdx, [jumlah]
    call scanf

    movsd xmm0, [jumlah]
    mulsd xmm0, [kurs]

    lea rcx, [hasil_idr]
    movq rdx, xmm0
    call printf


selesai:
    mov eax, 0
    add rsp, 32
    pop rbp
    ret