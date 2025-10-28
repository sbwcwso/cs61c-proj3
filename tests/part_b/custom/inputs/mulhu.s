# 测试用例1: 正数乘正数（结果高32位）
li a0, 0x12345678
li a1, 0x00000100
mulhu a2, a0, a1     # a2 = (0x12345678 * 0x100) >> 32

# 测试用例2: 大数乘法
li t0, 0xFFFFFFFF
li t1, 0xFFFFFFFF
mulhu t2, t0, t1     # t2 = (0xFFFFFFFF * 0xFFFFFFFF) >> 32 = 0xFFFFFFFE

# 测试用例3: 产生正高32位
li s0, 0x10000000
li s1, 0x10000000
mulhu s2, s0, s1     # s2 = (0x10000000 * 0x10000000) >> 32 = 0x01000000

# 测试用例4: 小数值测试（高32位为0）
li a3, 0x00001000
li a4, 0x00001000
mulhu a5, a3, a4     # a5 = (0x1000 * 0x1000) >> 32 = 0

# 测试用例5: 边界测试 - 最大无符号数
li x5, 0xFFFFFFFF
li x6, 0x00000001
mulhu x7, x5, x6     # x7 = (0xFFFFFFFF * 1) >> 32 = 0

# 测试用例6: 模式测试
li x8, 0x12345678
li x9, 0x87654321
mulhu x10, x8, x9    # x10 = (0x12345678 * 0x87654321) >> 32

# 测试用例7: 移动位测试
li x11, 0x00000001
li x12, 32
mulhu x13, x11, x12  # x13 = (1 * 32) >> 32 = 0

# 测试用例8: 高位数据乘法
li x14, 0x80000000
li x15, 0x80000000
mulhu x16, x14, x15  # x16 = (0x80000000 * 0x80000000) >> 32 = 0x40000000

# 测试用例9: 全1模式
li x17, 0xFFFFFFFF
li x18, 0xFFFFFFFF
mulhu x19, x17, x18  # x19 = (0xFFFFFFFF * 0xFFFFFFFF) >> 32 = 0xFFFFFFFE

# 测试用例10: 混合位模式
li x20, 0xAAAAAAAA
li x21, 0x55555555
mulhu x22, x20, x21  # x22 = (0xAAAAAAAA * 0x55555555) >> 32

# 测试用例11: 多步高32位乘法
li x23, 0x10000000
li x24, 0x10000000
li x25, 0x00000010
mulhu x26, x23, x24  # 先计算高32位: (0x10000000 * 0x10000000) >> 32 = 0x01000000
mulhu x27, x26, x25  # 再计算高32位: (0x01000000 * 0x10) >> 32 = 0

# 测试用例12: 大数乘小数
li x28, 0xFFFFFFFF
li x29, 0x00000002
mulhu x30, x28, x29  # x30 = (0xFFFFFFFF * 2) >> 32 = 0x00000001