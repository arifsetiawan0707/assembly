
.model small
.stack 100h

.data
    judul db 13,10,'====================================',13,10
          db '       PROGRAM PEMESANAN MAKANAN',13,10
          db '====================================',13,10,'$'

    menu db 13,10,'DAFTAR MENU MAKANAN',13,10
         db '1. Nasi Goreng  - Rp15000',13,10
         db '2. Mie Ayam     - Rp12000',13,10
         db '3. Bakso        - Rp13000',13,10
         db '4. Es Teh       - Rp5000',13,10
         db '------------------------------------',13,10
         db 'Pilih menu [1-4]: $'

    pesan_jumlah db 13,10,'Masukkan jumlah pesanan [1-9]: $'
    pesan_total db 13,10,13,10,'Total pembayaran: Rp $'

    pesan_sukses db 13,10,'Terima kasih sudah memesan!',13,10,'$'
    pesan_salah db 13,10,'Pilihan menu tidak valid!$'
    pesan_jumlah_salah db 13,10,'Jumlah harus antara 1 sampai 9!$'

    harga dw 0
    jumlah dw 0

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
    je nasi_goreng

    cmp al, '2'
    je mie_ayam

    cmp al, '3'
    je bakso

    cmp al, '4'
    je es_teh

    jmp pilihan_salah


nasi_goreng:
    mov harga, 15000
    jmp input_jumlah

mie_ayam:
    mov harga, 12000
    jmp input_jumlah

bakso:
    mov harga, 13000
    jmp input_jumlah

es_teh:
    mov harga, 5000
    jmp input_jumlah

input_jumlah:
    mov ah, 09h
    lea dx, pesan_jumlah
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    jb jumlah_salah

    cmp al, '9'
    ja jumlah_salah

    sub al, '0'
    mov ah, 0
    mov jumlah, ax

    mov ax, harga
    mov bx, jumlah
    mul bx

    push dx
    push ax

    mov ah, 09h
    lea dx, pesan_total
    int 21h

    pop ax
    pop dx
    call tampil_angka

    mov ah, 09h
    lea dx, pesan_sukses
    int 21h
    jmp selesai

pilihan_salah:
    mov ah, 09h
    lea dx, pesan_salah
    int 21h
    jmp selesai

jumlah_salah:
    mov ah, 09h
    lea dx, pesan_jumlah_salah
    int 21h
    jmp selesai

tampil_angka proc
    cmp dx, 0
    jne mulai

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
    div bx
    push dx
    inc cx

    xor dx, dx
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


selesai:
    mov ah, 4Ch
    int 21h

main endp
end main
