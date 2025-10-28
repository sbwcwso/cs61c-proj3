_start:
    # 测试 lui (加载高位立即数)
    lui a0, 0x12345        # a0 = 0x12345000
    lui a1, 0x00000        # a1 = 0x00000000
    lui a2, 0xFFFFF        # a2 = 0xFFFFF000
    lui a3, 0x7FFFF        # a3 = 0x7FFFF000 (最大正数高位)

    # 测试 auipc (PC加上高位立即数)
auipc_test:
    auipc t0, 0x10000      # t0 = PC + 0x10000000
    auipc t1, 0x00000      # t1 = PC + 0x00000000
    auipc t2, 0x80000      # t2 = PC + 0x80000000
    auipc t3, 0x7FFFF      # t3 = PC + 0x7FFFF000

    # 测试 auipc 与跳转指令结合使用
    auipc t4, 0x1          # t4 = PC + 0x1000
    addi t5, zero, 1       # 标记指令1
    
    # 测试 auipc 在分支中的使用
    auipc t6, 0x0          # t6 = 当前PC
    addi s0, t6, 40        # 计算目标地址
    jalr x0, s0, 0         # 跳转到目标地址
    
    # 这里不应该执行
    addi s1, zero, 1       # 错误标记
    
target_location:
    addi s2, zero, 1       # 目标位置标记
    
    # 测试 lui 与 addi 组合加载完整32位值
    lui s3, 0x12345        # s3 = 0x12345000
    addi s3, s3, 0x678     # s3 = 0x12345678
    
    lui s4, 0xFFFFF        # s4 = 0xFFFFF000
    addi s4, s4, -1        # s4 = 0xFFFFFFFF
    
    lui s5, 0x80000        # s5 = 0x80000000
    addi s5, s5, 0         # s5 = 0x80000000
