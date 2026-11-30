.model small
.stack 100h

.data
    judul db 13,10,'================================',13,10
          db '      KONVERSI MATA UANG',13,10
          db '================================',13,10,'$'

    menu db 13,10,'PILIH MENU',13,10
         db '1. IDR ke USD',13,10
         db '2. USD ke IDR',13,10
         db 'Masukkan pilihan [1/2]: $'

    pesan_idr db 13,10,'Masukkan jumlah Rupiah: Rp $'
    pesan_usd db 13,10,'Masukkan jumlah Dollar: $ $'

    hasil_usd db 13,10,'Hasil konversi: $'
    hasil_idr db 13,10,'Hasil konversi: Rp $'

    salah db 13,10,'Pilihan tidak valid!$'

    kurs dw 18059

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, judul
    int 21h

    mov ah, 09h
    lea dx, menu
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je idr_ke_usd

    cmp al, '2'
    je usd_ke_idr

    mov ah, 09h
    lea dx, salah
    int 21h
    jmp selesai

idr_ke_usd:
    mov ah, 09h
    lea dx, pesan_idr
    int 21h

    call input_angka

    xor dx, dx
    div kurs

    push ax

    mov ah, 09h
    lea dx, hasil_usd
    int 21h

    pop ax
    call tampil_angka
    jmp selesai

usd_ke_idr:
    mov ah, 09h
    lea dx, pesan_usd
    int 21h

    call input_angka

    mul kurs

    push ax

    mov ah, 09h
    lea dx, hasil_idr
    int 21h

    pop ax
    call tampil_angka


selesai:
    mov ah, 4Ch
    int 21h

input_angka proc
    xor bx, bx

input_loop:
    mov ah, 01h
    int 21h

    cmp al, 13
    je input_selesai

    cmp al, '0'
    jb input_loop

    cmp al, '9'
    ja input_loop

    sub al, '0'
    mov ah, 0

    push ax

    mov ax, bx
    mov cx, 10
    mul cx
    mov bx, ax

    pop ax
    add bx, ax

    jmp input_loop

input_selesai:
    mov ax, bx
    ret
input_angka endp

tampil_angka proc
    cmp ax, 0
    jne mulai

    mov dl, '0'
    mov ah, 02h
    int 21h
    ret

mulai:
    xor cx, cx
    mov bx, 10

bagi:
    xor dx, dx
    div bx

    push dx
    inc cx

    cmp ax, 0
    jne bagi

cetak:
    pop dx
    add dl, '0'

    mov ah, 02h
    int 21h

    loop cetak

    ret
tampil_angka endp

end main