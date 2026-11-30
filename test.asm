default rel
global main

extern printf
extern scanf

section .data

judul db 10, "================================", 10
      db "      KONVERSI MATA UANG", 10
      db "================================", 10, 0

menu db 10, "PILIH MENU", 10
     db "1. IDR ke USD", 10
     db "2. USD ke IDR", 10
     db 0

pilih db "Masukkan pilihan [1/2]: ", 0

pesan_idr db "Masukkan jumlah Rupiah : Rp ", 0
pesan_usd db "Masukkan jumlah Dollar : $ ", 0

hasil_usd db 10, "Hasil konversi : $ %.2f", 10, 0
hasil_idr db 10, "Hasil konversi : Rp %.2f", 10, 0

salah db 10, "Pilihan tidak valid!", 10, 0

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

    lea rcx, [pilih]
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