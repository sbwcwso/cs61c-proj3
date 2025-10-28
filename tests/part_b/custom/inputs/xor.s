# 测试用例1: 基本异或操作
li a0, 0x0000FFFF
li a1, 0x0000FFFF
xor a2, a0, a1     # a2 = 0x0000FFFF ^ 0x0000FFFF = 0x00000000

# 测试用例2: 不同位模式
li t0, 0xAAAAAAAA
li t1, 0x55555555
xor t2, t0, t1     # t2 = 0xAAAAAAAA ^ 0x55555555 = 0xFFFFFFFF

# 测试用例3: 部分位翻转
li s0, 0x12345678
li s1, 0x0000FFFF
xor s2, s0, s1     # s2 = 0x12345678 ^ 0x0000FFFF = 0x1234A987

# 测试用例4: 与0异或（保持不变）
li a3, 0xDEADBEEF
li a4, 0
xor a5, a3, a4     # a5 = 0xDEADBEEF ^ 0 = 0xDEADBEEF

# 测试用例5: 与全1异或（位取反）
li x5, 0x12345678
li x6, 0xFFFFFFFF
xor x7, x5, x6     # x7 = 0x12345678 ^ 0xFFFFFFFF = 0xEDCBA987

# 测试用例6: 相同寄存器
li x8, 0x13579BDF
xor x9, x8, x8     # x9 = 0x13579BDF ^ 0x13579BDF = 0x00000000

# 测试用例7: 模式测试1
li x10, 0xFF00FF00
li x11, 0x00FF00FF
xor x12, x10, x11  # x12 = 0xFF00FF00 ^ 0x00FF00FF = 0xFFFFFFFF

# 测试用例8: 模式测试2
li x13, 0x0F0F0F0F
li x14, 0xF0F0F0F0
xor x15, x13, x14  # x15 = 0x0F0F0F0F ^ 0xF0F0F0F0 = 0xFFFFFFFF

# 测试用例9: 边界测试
li x16, 0x80000000
li x17, 0x7FFFFFFF
xor x18, x16, x17  # x18 = 0x80000000 ^ 0x7FFFFFFF = 0xFFFFFFFF

# 测试用例10: 逐位翻转测试
li x19, 0x00000001
li x20, 0x00000003
xor x21, x19, x20  # x21 = 0x00000001 ^ 0x00000003 = 0x00000002

# 测试用例11: 多步异或操作
li x22, 0x12345678
li x23, 0x87654321
li x24, 0x11111111
xor x25, x22, x23  # 先计算 0x12345678 ^ 0x87654321 = 0x95511559
xor x26, x25, x24  # 再计算 0x95511559 ^ 0x11111111 = 0x84400448

# 测试用例12: 奇偶校验模式
li x27, 0x10101010
li x28, 0x01010101
xor x29, x27, x28  # x29 = 0x10101010 ^ 0x01010101 = 0x11111111