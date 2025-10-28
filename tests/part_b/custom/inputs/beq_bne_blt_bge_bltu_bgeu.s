_start:
    # 测试 beq (相等时分支)
    li a0, 10
    li a1, 10
    beq a0, a1, beq_target1
    j beq_fail1
beq_target1:
    li t0, 1              # 如果跳转成功，执行这里
beq_fail1:

    li a2, 20
    beq a0, a2, beq_fail2 # 不相等，不应该跳转
    li t1, 2              # 应该执行这里
beq_fail2:

    # 测试 bne (不相等时分支)
    li a3, 30
    li a4, 40
    bne a3, a4, bne_target1
    j bne_fail1
bne_target1:
    li t2, 3              # 如果跳转成功，执行这里
bne_fail1:

    li a5, 50
    li a6, 50
    bne a5, a6, bne_fail2 # 相等，不应该跳转
    li t3, 4              # 应该执行这里
bne_fail2:

    # 测试 blt (有符号小于时分支)
    li s0, -5
    li s1, 5
    blt s0, s1, blt_target1
    j blt_fail1
blt_target1:
    li t4, 5              # 如果跳转成功，执行这里
blt_fail1:

    li s2, 10
    li s3, 5
    blt s2, s3, blt_fail2 # 10不小于5，不应该跳转
    li t5, 6              # 应该执行这里
blt_fail2:

    # 测试 bge (有符号大于等于时分支)
    li s4, 10
    li s5, 5
    bge s4, s5, bge_target1
    j bge_fail1
bge_target1:
    li t6, 7              # 如果跳转成功，执行这里
bge_fail1:

    li s6, -10
    li s7, -5
    bge s6, s7, bge_fail2 # -10不大于等于-5，不应该跳转
    li s8, 8              # 应该执行这里
bge_fail2:

    # 测试 bltu (无符号小于时分支)
    li s9, 0x00000000
    li s10, 0xFFFFFFFF
    bltu s9, s10, bltu_target1
    j bltu_fail1
bltu_target1:
    li s11, 9             # 如果跳转成功，执行这里
bltu_fail1:

    li a7, 0xFFFFFFFF
    li a0, 0x00000000
    bltu a7, a0, bltu_fail2 # 0xFFFFFFFF不小于0x00000000，不应该跳转
    li a1, 10             # 应该执行这里
bltu_fail2:

    # 测试 bgeu (无符号大于等于时分支)
    li a2, 0xFFFFFFFF
    li a3, 0x00000001
    bgeu a2, a3, bgeu_target1
    j bgeu_fail1
bgeu_target1:
    li a4, 11             # 如果跳转成功，执行这里
bgeu_fail1:

    li a5, 0x00000001
    li a6, 0xFFFFFFFF
    bgeu a5, a6, bgeu_fail2 # 0x00000001不大于等于0xFFFFFFFF，不应该跳转
    li a7, 12             # 应该执行这里
bgeu_fail2:
