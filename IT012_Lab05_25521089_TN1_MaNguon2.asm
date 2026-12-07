# ?ô Anh Minh - 25521089
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add $a0, $v0, $0
  jal tier
  # >>> in "Bac: " roi in ket qua cua tier
  add $t0, $v0, $0
  li $v0, 4
  la $a0, msg
  syscall
  add $a0, $t0, $0
  li $v0, 1
  add $a0, $t0, $0
  syscall
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t0, $a0, 101
  bne $t0, $0, one
  slti $t0, $a0, 151
  bne $t0, $0, two
  slti $t0, $a0, 201
  bne $t0, $0, three
  slti $t0, $a0, 201
  beq $t0, $0, four
one:
  li $v0, 1
  j end
two:
  li $v0, 2
  j end
three:
  li $v0, 3	
  j end
four:
  li $v0, 4
end:
  jr   $ra
