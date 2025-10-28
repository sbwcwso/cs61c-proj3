    j _start

func_a:
    addi t1, zero, 2       # func_a内容
    jalr x0, ra, 0         # 返回

func_b:
    addi t3, zero, 4       # func_b内容
    jalr x0, ra, 0         # 返回

_start:
    # 测试 jal 基本功能
    jal ra, func_a         # 跳转到func_a，ra = PC + 4
    addi t0, zero, 1       # 返回后执行这里


    # 测试 jalr 基本功能
    la a0, func_b          # 加载func_b地址
    jalr ra, a0, 0         # 跳转到func_b
    addi t2, zero, 3       # 返回后执行这里


    # 测试 jalr 带正偏移量
    la a1, data_block 
    jalr ra, a1, 8         # 跳转到data_block + 8
    addi t4, zero, 5       # data_block 返回后执行这里
    j end

data_block:
    nop
    nop
    addi t5, zero, 6       # 偏移8：目标位置
    la a1, data_block

    # 测试 jalr 带负偏移量
    jalr x0, a1, -4

end:
