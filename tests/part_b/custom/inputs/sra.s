# 测试用例1: 正数算术右移 - 移动1位
li a0, 0x00000002
li a1, 1
sra a2, a0, a1     # a2 = 0x00000002 >> 1 = 0x00000001

# 测试用例2: 负数算术右移 - 移动1位
li t0, 0xFFFFFFFE  # -2
li t1, 1
sra t2, t0, t1     # t2 = 0xFFFFFFFE >> 1 = 0xFFFFFFFF (-1)

# 测试用例3: 移动0位
li s0, 0x12345678
li s1, 0
sra s2, s0, s1     # s2 = 0x12345678 >> 0 = 0x12345678
li s3, 0x87654321  # 负数
sra s4, s3, s1     # s4 = 0x87654321 >> 0 = 0x87654321

# 测试用例4: 移动31位（最大有效位移）
li a3, 0x80000000  # 最小负数
li a4, 31
sra a5, a3, a4     # a5 = 0x80000000 >> 31 = 0xFFFFFFFF (-1)

# 测试用例5: 正数移动31位
li x5, 0x7FFFFFFF  # 最大正数
li x6, 31
sra x7, x5, x6     # x7 = 0x7FFFFFFF >> 31 = 0x00000000

# 测试用例6: 移动超过31位（取低5位）
li x8, 0x80000000  # 最小负数
li x9, 33          # 33 mod 32 = 1
sra x10, x8, x9    # x10 = 0x80000000 >> 1 = 0xC0000000

# 测试用例7: 模式测试 - 正数
li x11, 0x00000F00
li x12, 8
sra x13, x11, x12  # x13 = 0x00000F00 >> 8 = 0x0000000F

# 测试用例8: 模式测试 - 负数
li x14, 0xFFFF0F00  # 负数
li x15, 8
sra x16, x14, x15  # x16 = 0xFFFF0F00 >> 8 = 0xFFFFFF0F

# 测试用例9: 相同寄存器
li x17, 0x00000018  # 正数
sra x18, x17, x17  # x18 = 0x00000018 >> 3 = 0x00000003
li x19, 0xFFFFFFE8  # -24
sra x20, x19, x19  # x20 = 0xFFFFFFE8 >> 3 = 0xFFFFFFFD (-3)

# 测试用例10: 边界模式测试
li x21, 0x55555555  # 正数
li x22, 1
sra x23, x21, x22  # x23 = 0x55555555 >> 1 = 0x2AAAAAAA
li x24, 0xAAAAAAAA  # 负数
sra x25, x24, x22  # x25 = 0xAAAAAAAA >> 1 = 0xD5555555

# 测试用例11: 多步算术右移
li x26, 0x00000100  # 正数
li x27, 2
li x28, 3
sra x29, x26, x27  # 先右移2位: 0x00000100 >> 2 = 0x00000040
sra x30, x29, x28  # 再右移3位: 0x00000040 >> 3 = 0x00000008

# 测试用例12: 负数多步算术右移
li x31, 0xFFFFFE00  # -512
li t3, 2
li t4, 3
sra t5, x31, t3    # 先右移2位: 0xFFFFFE00 >> 2 = 0xFFFFFF80 (-128)
sra t6, t5, t4     # 再右移3位: 0xFFFFFF80 >> 3 = 0xFFFFFFF0 (-16)