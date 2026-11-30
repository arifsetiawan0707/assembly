
.model small
.stack 100h

.data
    judul db 13,10,'===== BIODATA MAHASISWA =====',13,10,'$'

    p1 db 13,10,'Masukkan Nama       : $'
    p2 db 13,10,'Masukkan NIM        : $'
    p3 db 13,10,'Masukkan Alamat     : $'
    p4 db 13,10,'Masukkan Kampus     : $'
    p5 db 13,10,'Masukkan Fakultas   : $'
    p6 db 13,10,'Masukkan Prodi      : $'

    hasil db 13,10,13,10,'===== HASIL BIODATA =====',13,10,'$'

    h1 db 13,10,'Nama       : $'
    h2 db 13,10,'NIM        : $'
    h3 db 13,10,'Alamat     : $'
    h4 db 13,10,'Kampus     : $'
    h5 db 13,10,'Fakultas   : $'
    h6 db 13,10,'Prodi      : $'

    nama    db 50,0,51 dup('$')
    nim     db 20,0,21 dup('$')
    alamat  db 60,0,61 dup('$')
    kampus  db 50,0,51 dup('$')
    fakultas db 50,0,51 dup('$')
    prodi   db 50,0,51 dup('$')

.code
main proc
    mov ax,@data
    mov ds,ax

    ; Judul
    mov ah,09h
    lea dx,judul
    int 21h

    ; Input Nama
    mov ah,09h
    lea dx,p1
    int 21h

    mov ah,0Ah
    lea dx,nama
    int 21h

    mov bl,nama[1]
    mov bh,0
    mov byte ptr nama[bx+2],'$'

    ; Input NIM
    mov ah,09h
    lea dx,p2
    int 21h

    mov ah,0Ah
    lea dx,nim
    int 21h

    mov bl,nim[1]
    mov bh,0
    mov byte ptr nim[bx+2],'$'

    ; Input Alamat
    mov ah,09h
    lea dx,p3
    int 21h

    mov ah,0Ah
    lea dx,alamat
    int 21h

    mov bl,alamat[1]
    mov bh,0
    mov byte ptr alamat[bx+2],'$'

    ; Input Kampus
    mov ah,09h
    lea dx,p4
    int 21h

    mov ah,0Ah
    lea dx,kampus
    int 21h

    mov bl,kampus[1]
    mov bh,0
    mov byte ptr kampus[bx+2],'$'

    ; Input Fakultas
    mov ah,09h
    lea dx,p5
    int 21h

    mov ah,0Ah
    lea dx,fakultas
    int 21h

    mov bl,fakultas[1]
    mov bh,0
    mov byte ptr fakultas[bx+2],'$'

    ; Input Prodi
    mov ah,09h
    lea dx,p6
    int 21h

    mov ah,0Ah
    lea dx,prodi
    int 21h

    mov bl,prodi[1]
    mov bh,0
    mov byte ptr prodi[bx+2],'$'

    ; Menampilkan hasil
    mov ah,09h
    lea dx,hasil
    int 21h

    lea dx,h1
    int 21h
    lea dx,nama+2
    int 21h

    lea dx,h2
    int 21h
    lea dx,nim+2
    int 21h

    lea dx,h3
    int 21h
    lea dx,alamat+2
    int 21h

    lea dx,h4
    int 21h
    lea dx,kampus+2
    int 21h

    lea dx,h5
    int 21h
    lea dx,fakultas+2
    int 21h

    lea dx,h6
    int 21h
    lea dx,prodi+2
    int 21h

    ; Keluar program
    mov ah,4Ch
    int 21h

main endp
end main
