_start:
    ############################################
    # 初始化寄存器
    ############################################
    lui   sp, 0x80000        # 设置栈顶地址
    addi  s0, x0, 0x10       # s0 = 16
    addi  s1, x0, 0x20       # s1 = 32
    addi  a0, x0, 0x05       # a0 = 5

    ############################################
    # 算术与逻辑运算测试
    ############################################
    add   t0, s0, s1         # t0 = 16 + 32 = 48
    sub   t1, s1, s0         # t1 = 32 - 16 = 16
    mul   t2, t0, t1         # t2 = 48 * 16 = 768

    mulh  s0, t2, t1         # s0 = 高位部分 (测试)
    mulhu s1, t2, t1         # s1 = 高位部分 (无符号)
    sll   t0, t0, a0         # 左移
    srl   t1, t0, a0         # 逻辑右移
    sra   t2, t0, a0         # 算术右移
    slt   s0, s0, s1         # s0 = (s0 < s1) ? 1 : 0
    xor   s1, s0, s1         # s1 = s0 XOR s1
    or    t0, s0, s1         # OR 测试
    and   t1, s0, s1         # AND 测试

    ############################################
    # 立即数算术与逻辑
    ############################################
    addi  t0, t0, 10         # 加立即数
    slli  t1, t1, 2          # 左移立即数
    slti  t2, t1, 100        # 比较立即数
    xori  s0, s0, 0x55       # XOR 立即数
    srli  s1, s1, 1          # 逻辑右移立即数
    srai  t0, t0, 3          # 算术右移立即数
    ori   t1, t1, 0x33       # OR 立即数
    andi  t2, t2, 0x7F       # AND 立即数

    ############################################
    # 内存访问（通过栈）
    ############################################
    addi  sp, sp, -32        # 分配栈空间
    sw    t0, 0(sp)          # 存 word
    sh    t1, 4(sp)          # 存 half
    sb    t2, 8(sp)          # 存 byte

    lw    s0, 0(sp)          # 读 word
    lh    s1, 4(sp)          # 读 half
    lb    a0, 8(sp)          # 读 byte

    ############################################
    # 分支测试
    ############################################
    beq   s0, s1, equal_label
    bne   s0, s1, not_equal_label

equal_label:
    addi  t0, x0, 1
    j     branch_done

not_equal_label:
    addi  t0, x0, 2

branch_done:
    blt   s0, s1, less_label
    bge   s0, s1, greater_label

less_label:
    addi  t1, x0, 3
    j     branch_end

greater_label:
    addi  t1, x0, 4

branch_end:
    bltu  s0, s1, uless_label
    bgeu  s0, s1, uge_label

uless_label:
    addi  t2, x0, 5
    j     branch_final

uge_label:
    addi  t2, x0, 6

branch_final:
    ############################################
    # 高位立即数与 PC 相对跳转
    ############################################
    auipc t0, 0              # t0 = PC
    lui   t1, 0x12345        # t1 = 0x12345000
    jal   ra, func_call      # 测试 jal

    ############################################
    # 结束测试
    ############################################
    addi  a0, x0, 0
    j     end

func_call:
    addi  a0, x0, 42
    jalr  x0, ra, 0          # 返回

end:
    addi  sp, sp, 32
    nop                      # 程序结束占位