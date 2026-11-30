
.model small
.stack 100h

.data
    judul db 13,10,'===== KALKULATOR SEDERHANA =====',13,10,'$'

    p1 db 13,10,'Masukkan angka pertama (0-9): $'
    p2 db 13,10,'Masukkan angka kedua (0-9): $'

    menu db 13,10,13,10,'Pilih Operasi:',13,10
         db '1. Penjumlahan (+)',13,10
         db '2. Pengurangan (-)',13,10
         db '3. Perkalian (*)',13,10
         db '4. Pembagian (/)',13,10
         db 'Pilihan: $'

    hasil db 13,10,'Hasil: $'
    error db 13,10,'Error: Pembagian dengan nol!',13,10,'$'
    salah db 13,10,'Pilihan tidak valid!',13,10,'$'

    angka1 db ?
    angka2 db ?
    nilai  db ?
    tanda  db 0

.code
main proc
    mov ax,@data
    mov ds,ax

    ; Menampilkan judul
    mov ah,09h
    lea dx,judul
    int 21h

    ; Input angka pertama
    mov ah,09h
    lea dx,p1
    int 21h

    mov ah,01h
    int 21h
    sub al,'0'
    mov angka1,al

    ; Input angka kedua
    mov ah,09h
    lea dx,p2
    int 21h

    mov ah,01h
    int 21h
    sub al,'0'
    mov angka2,al

    ; Menampilkan menu
    mov ah,09h
    lea dx,menu
    int 21h

    mov ah,01h
    int 21h

    ; Memilih operasi
    cmp al,'1'
    je tambah

    cmp al,'2'
    je kurang

    cmp al,'3'
    je kali

    cmp al,'4'
    je bagi

    jmp pilihan_salah

tambah:
    mov al,angka1
    add al,angka2
    mov nilai,al
    mov tanda,0
    jmp tampil

kurang:
    mov al,angka1
    cmp al,angka2
    jae kurang_positif

    mov al,angka2
    sub al,angka1
    mov nilai,al
    mov tanda,1
    jmp tampil

kurang_positif:
    sub al,angka2
    mov nilai,al
    mov tanda,0
    jmp tampil

kali:
    mov al,angka1
    mul angka2
    mov nilai,al
    mov tanda,0
    jmp tampil

bagi:
    cmp angka2,0
    je pembagian_error

    mov al,angka1
    mov ah,0
    div angka2
    mov nilai,al
    mov tanda,0
    jmp tampil

; Menampilkan hasil
tampil:
    mov ah,09h
    lea dx,hasil
    int 21h

    ; Menampilkan tanda negatif
    cmp tanda,1
    jne cetak_angka

    mov ah,02h
    mov dl,'-'
    int 21h

cetak_angka:
    mov al,nilai
    mov ah,0
    mov bl,10
    div bl

    mov cl,ah
    mov ch,al

    ; Menampilkan angka puluhan jika ada
    cmp ch,0
    je satuan

    mov dl,ch
    add dl,'0'
    mov ah,02h
    int 21h

satuan:
    mov dl,cl
    add dl,'0'
    mov ah,02h
    int 21h

    jmp selesai

pembagian_error:
    mov ah,09h
    lea dx,error
    int 21h
    jmp selesai

pilihan_salah:
    mov ah,09h
    lea dx,salah
    int 21h

selesai:
    mov ah,4Ch
    int 21h

main endp
end main
