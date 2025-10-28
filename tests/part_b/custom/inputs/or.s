# 测试用例1: 基本或操作
li a0, 0x0000FFFF
li a1, 0xFFFF0000
or a2, a0, a1     # a2 = 0x0000FFFF | 0xFFFF0000 = 0xFFFFFFFF

# 测试用例2: 部分位设置
li t0, 0x12345678
li t1, 0x0000000F
or t2, t0, t1     # t2 = 0x12345678 | 0x0000000F = 0x1234567F

# 测试用例3: 与0或（保持不变）
li s0, 0xDEADBEEF
li s1, 0
or s2, s0, s1     # s2 = 0xDEADBEEF | 0 = 0xDEADBEEF

# 测试用例4: 与全1或（全1）
li a3, 0x12345678
li a4, 0xFFFFFFFF
or a5, a3, a4     # a5 = 0x12345678 | 0xFFFFFFFF = 0xFFFFFFFF

# 测试用例5: 相同寄存器
li x5, 0x13579BDF
or x6, x5, x5     # x6 = 0x13579BDF | 0x13579BDF = 0x13579BDF

# 测试用例6: 位模式组合1
li x7, 0xFF00FF00
li x8, 0x00FF00FF
or x9, x7, x8     # x9 = 0xFF00FF00 | 0x00FF00FF = 0xFFFFFFFF

# 测试用例7: 位模式组合2
li x10, 0x0F0F0F0F
li x11, 0xF0F0F0F0
or x12, x10, x11  # x12 = 0x0F0F0F0F | 0xF0F0F0F0 = 0xFFFFFFFF

# 测试用例8: 边界测试
li x13, 0x80000000
li x14, 0x7FFFFFFF
or x15, x13, x14  # x15 = 0x80000000 | 0x7FFFFFFF = 0xFFFFFFFF

# 测试用例9: 设置特定位
li x16, 0x00000000
li x17, 0x00000001
or x18, x16, x17  # x18 = 0x00000000 | 0x00000001 = 0x00000001

# 测试用例10: 设置多个位
li x19, 0x00000000
li x20, 0x00001800
or x21, x19, x20  # x21 = 0x00000000 | 0x00001800 = 0x00001800

# 测试用例11: 多步或操作
li x22, 0x11001100
li x23, 0x00110011
li x24, 0x10101010
or x25, x22, x23  # 先计算 0x11001100 | 0x00110011 = 0x11111111
or x26, x25, x24  # 再计算 0x11111111 | 0x10101010 = 0x11111111

# 测试用例12: 混合位设置
li x27, 0x12340000
li x28, 0x00005678
or x29, x27, x28  # x29 = 0x12340000 | 0x00005678 = 0x12345678