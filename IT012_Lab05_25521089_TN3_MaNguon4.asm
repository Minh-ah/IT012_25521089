# ?? Anh Minh - 25521089
# Ma nguon 4 -- thu tuc long nhau (co loi)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall
# report: in dien nang cua mot thang
report:
  addi $sp, $sp, -8     # mo dau: cap phat khung 2 tu
  sw   $ra, 4($sp)      # cat dia chi tro ve
  sw   $s3, 0($sp)      # cat thanh ghi $s se dung

  jal  usage            # $v0 = dien nang
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  lw   $s3, 0($sp)      # ket thuc: khoi phuc
  lw   $ra, 4($sp)
  addi $sp, $sp, 8      # giai phong khung
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
