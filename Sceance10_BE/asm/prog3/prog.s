#Variables initialisées (constantes)
.data
vide: .space 1
    .align 2

.bss
message_recu: .space 256
fin_message_recu:

.section .uart
uart_rx : .space 1    
uart_tx : .space 1    

#Programme
.text
.global _start

_start:
    la x10, message_recu      # pointeur de stockage
    la x12, uart_rx           # adresse UART RX

boucle_lecture:
    lb x20, 0(x12)            # lire caractère depuis UART
    sb x20, 0(x10)            # stocker dans buffer
    beq x20, x0, fin_lecture  # si 0 -> fin
    addi x10, x10, 1          # avancer dans message_recu
    j boucle_lecture

fin_lecture:
    j fin_lecture             # stopper ici
