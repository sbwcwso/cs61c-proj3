# 测试用例1: 基本与操作
li a0, 0x0000FFFF
li a1, 0xFFFF0000
and a2, a0, a1     # a2 = 0x0000FFFF & 0xFFFF0000 = 0x00000000

# 测试用例2: 位掩码操作
li t0, 0x12345678
li t1, 0x000000FF
and t2, t0, t1     # t2 = 0x12345678 & 0x000000FF = 0x00000078

# 测试用例3: 与全1与（保持不变）
li s0, 0xDEADBEEF
li s1, 0xFFFFFFFF
and s2, s0, s1     # s2 = 0xDEADBEEF & 0xFFFFFFFF = 0xDEADBEEF

# 测试用例4: 与0与（清零）
li a3, 0x12345678
li a4, 0
and a5, a3, a4     # a5 = 0x12345678 & 0 = 0x00000000

# 测试用例5: 相同寄存器
li x5, 0x13579BDF
and x6, x5, x5     # x6 = 0x13579BDF & 0x13579BDF = 0x13579BDF

# 测试用例6: 位模式提取1
li x7, 0xFF00FF00
li x8, 0x0F0F0F0F
and x9, x7, x8     # x9 = 0xFF00FF00 & 0x0F0F0F0F = 0x0F000F00

# 测试用例7: 位模式提取2
li x10, 0xAAAAAAAA
li x11, 0x55555555
and x12, x10, x11  # x12 = 0xAAAAAAAA & 0x55555555 = 0x00000000

# 测试用例8: 边界测试
li x13, 0x80000000
li x14, 0x7FFFFFFF
and x15, x13, x14  # x15 = 0x80000000 & 0x7FFFFFFF = 0x00000000

# 测试用例9: 提取特定位
li x16, 0x12345678
li x17, 0x00000001
and x18, x16, x17  # x18 = 0x12345678 & 0x00000001 = 0x00000000

# 测试用例10: 提取高位
li x19, 0x12345678
li x20, 0xFF000000
and x21, x19, x20  # x21 = 0x12345678 & 0xFF000000 = 0x12000000

# 测试用例11: 多步与操作
li x22, 0xFFFFFFFF
li x23, 0xFFFF0000
li x24, 0x0000FFFF
and x25, x22, x23  # 先计算 0xFFFFFFFF & 0xFFFF0000 = 0xFFFF0000
and x26, x25, x24  # 再计算 0xFFFF0000 & 0x0000FFFF = 0x00000000

# 测试用例12: 奇偶检查
li x27, 0x13579BDF
li x28, 0x00000001
and x29, x27, x28  # x29 = 0x13579BDF & 0x00000001 = 0x00000001