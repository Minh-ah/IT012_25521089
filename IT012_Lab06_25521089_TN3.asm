# ?? Anh Minh - 25521089
# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
.data
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
        .word  85,  80,  83,  95, 118, 300, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1..6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word  n1, n2, n3, n4, n5, n6
.text
.globl main
main:
  li   $s0, 111           # hai gia tri dung de kiem tra
  li   $s1, 222
  la   $a0, aqi
  li   $a1, 24
  la   $a2, cnt
  jal  day_report
  add  $s2, $v0, $zero    # so gio tu muc Kem tro len
  la   $a0, cnt
  jal  print_counts
  li   $v0, 4
  la   $a0, mbad
  syscall
  li   $v0, 1
  add  $a0, $s2, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $s3, $v0, $zero    # AQI cao nhat
  add  $s4, $v1, $zero    # gio cao nhat
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $s3, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  li   $v0, 10
  syscall
# Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
# day_report: $a0 = dia chi mang aqi, $a1 = so gio,
#   $a2 = dia chi mang cnt; voi moi gio co muc k thi
#   cnt[k-1] tang 1; tra ve $v0 = so gio co muc >= 3
day_report:
  # >>> mo dau: cap phat khung, cat $ra va cac $s se dung
  addi $sp, $sp, -24
  sw $ra, 0($sp)
  sw $s0, 4($sp)
  sw $s1, 8($sp)
  sw $s2, 12($sp)
  sw $s3, 16($sp)
  sw $s4, 20($sp)
  # >>> chep tham so sang $s; i = 0; dem = 0
  add $s0, $a0, $0
  add $s1, $a1, $0
  add $s2, $a2, $0
  addi $s3, $0, 0
  addi $s4, $0, 0
dr_loop:
  # >>> thoat neu i == so gio
  beq $s3, $s1, dr_done
  # >>> $a0 = aqi[i]; goi aqi_level
  sll $t0, $s3, 2
  add $t0, $t0, $s0
  lw $a0, 0($t0)
  jal aqi_level
  # >>> cnt[muc - 1] = cnt[muc - 1] + 1  (lw, addi, sw)
  addi $t0, $v0, -1
  sll  $t0, $t0, 2
  add  $t0, $s2, $t0
  lw   $t1, 0($t0)
  addi $t1, $t1, 1
  sw   $t1, 0($t0)
  # >>> neu muc >= 3 thi dem = dem + 1
  slti $t2, $v0, 3
  bne $t2, $0, dr_skip
  addi $s4, $s4, 1
  # >>> i = i + 1, quay lai dr_loop
dr_skip:
  addi $s3, $s3, 1
  j dr_loop
dr_done:
  # >>> $v0 = dem
  add $v0, $s4, $0
  # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
  lw   $ra, 0($sp)
  lw   $s0, 4($sp)
  lw   $s1, 8($sp)
  lw   $s2, 12($sp)
  lw   $s3, 16($sp)
  lw   $s4, 20($sp)
  addi $sp, $sp, 24
  jr   $ra

# >>> chep aqi_level (Buoc 1.1) va max_hour (Buoc 2.2) vao day
aqi_level:
  addi $v0, $0, 1
  slti $t0, $a0, 51
  bne $t0, $0, aqi_end
  addi $v0, $v0, 1
  slti $t0, $a0, 101
  bne $t0, $0, aqi_end
  addi $v0, $v0, 1
  slti $t0, $a0, 151
  bne $t0, $0, aqi_end
  addi $v0, $v0, 1
  slti $t0, $a0, 201
  bne $t0, $0, aqi_end
  addi $v0, $v0, 1
  slti $t0, $a0, 301
  bne $t0, $0, aqi_end
  addi $v0, $v0, 1
  slti $t0, $a0, 501
  bne $t0, $0, aqi_end
aqi_end:  
  jr   $ra
max_hour:
  lw $v0, 0($a0)
  addi $v1, $0, 0
  addi $t0, $0, 1
loop:
  slt $t2, $t0, $a1
  beq $t2, $0, done
  sll $t1, $t0, 2
  add $t1, $a0, $t1
  lw $t3, 0($t1)
  slt $t2, $v0, $t3
  beq $t2, $0, skip
  add $v0, $t3, $0
  add $v1, $0, $t0
skip: 
  addi $t0, $t0, 1
  j loop
done:
  jr   $ra

# print_counts (cho san): $a0 = dia chi mang cnt
print_counts:
  add  $t0, $a0, $zero    # con tro vao cnt
  la   $t1, names         # con tro vao bang ten muc
  li   $t2, 6             # so muc con lai
pc_loop:
  beq  $t2, $zero, pc_done
  li   $v0, 4
  lw   $a0, 0($t1)        # ten muc
  syscall
  la   $a0, colon
  syscall
  li   $v0, 1
  lw   $a0, 0($t0)        # so gio cua muc
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  addi $t0, $t0, 4
  addi $t1, $t1, 4
  addi $t2, $t2, -1
  j    pc_loop
pc_done:
  jr   $ra