#Calcul de la somme de deux entiers signés codés en complément à 2 sur un octet

#Variables initialisées (constantes)
    .data
const_a:  .byte 5
const_b:  .byte 7

#Variables initialiées à zéro    
    .bss
var_c:    .byte 0

#Programme
    .text
    lb x1,const_a
    lb x2,const_b
    add x3,x1,x2
    la x4,var_c
    sb x3,0(x4)
loop:
     j loop
