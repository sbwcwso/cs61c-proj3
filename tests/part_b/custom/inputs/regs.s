_start:
    # ==================== 第一阶段：基础功能测试 ====================
    
    # 测试 1: x0 (zero) 寄存器只读特性
    addi x1, x0, 0x123          # x1 = 0x123, 验证x0可作为源
    addi x0, x1, 0x456          # 写入x0应被忽略
    
    # 测试 2: 寄存器基础数据流
    addi x1, x0, 0x111          # x1 = 0x111
    addi x2, x0, 0x222          # x2 = 0x222  
    addi x3, x0, 0x333          # x3 = 0x333
    
    # 测试 3: 数据传递链
    add x4, x1, x2              # x4 = x1 + x2
    add x5, x2, x3              # x5 = x2 + x3
    add x6, x4, x5              # x6 = x4 + x5
    
    # ==================== 第二阶段：所有寄存器遍历测试 ====================
    
    # 使用不同模式初始化所有寄存器 (使用 lui + addi 组合，注意立即数范围)
    lui x1, 0x1                 # x1 = 0x00001000
    addi x1, x1, 1              # x1 = 0x00001001
    
    lui x2, 0x2                 # x2 = 0x00002000  
    addi x2, x2, 2              # x2 = 0x00002002
    
    lui x3, 0x4                 # x3 = 0x00004000
    addi x3, x3, 4              # x3 = 0x00004004
    
    lui x4, 0x8                 # x4 = 0x00008000
    addi x4, x4, 8              # x4 = 0x00008008
    
    lui x5, 0x10                # x5 = 0x00010000
    addi x5, x5, 0x10           # x5 = 0x00010010
    
    lui x6, 0x20                # x6 = 0x00020000
    addi x6, x6, 0x20           # x6 = 0x00020020
    
    lui x7, 0x40                # x7 = 0x00040000
    addi x7, x7, 0x40           # x7 = 0x00040040
    
    lui x8, 0x80                # x8 = 0x00080000
    addi x8, x8, 0x80           # x8 = 0x00080080
    
    lui x9, 0x100               # x9 = 0x00100000
    addi x9, x9, 0x100          # x9 = 0x00100100
    
    lui x10, 0x200              # x10 = 0x00200000
    addi x10, x10, 0x200        # x10 = 0x00200200
    
    lui x11, 0x400              # x11 = 0x00400000
    addi x11, x11, 0x400        # x11 = 0x00400400
    
    # 对于超过 0x7FF 的值，使用多个指令构造
    lui x12, 0x800              # x12 = 0x00800000
    addi x12, x12, 0x7FF        # x12 = 0x008007FF
    addi x12, x12, 1            # x12 = 0x00800800
    
    lui x13, 0x1000             # x13 = 0x01000000
    addi x13, x13, 0x7FF        # x13 = 0x010007FF  
    addi x13, x13, 1            # x13 = 0x01000800
    
    lui x14, 0x2000             # x14 = 0x02000000
    addi x14, x14, 0x7FF        # x14 = 0x020007FF
    addi x14, x14, 1            # x14 = 0x02000800
    
    lui x15, 0x4000             # x15 = 0x04000000
    addi x15, x15, 0x7FF        # x15 = 0x040007FF
    addi x15, x15, 1            # x15 = 0x04000800
    
    lui x16, 0x8000             # x16 = 0x08000000
    addi x16, x16, 0x7FF        # x16 = 0x080007FF
    addi x16, x16, 1            # x16 = 0x08000800
    
    # 继续初始化剩余寄存器，使用移位操作
    addi x17, x0, 0x11
    slli x17, x17, 16           # x17 = 0x00110000
    
    addi x18, x0, 0x22  
    slli x18, x18, 16           # x18 = 0x00220000
    
    addi x19, x0, 0x44
    slli x19, x19, 16           # x19 = 0x00440000
    
    addi x20, x0, 0x88
    slli x20, x20, 16           # x20 = 0x00880000
    
    addi x21, x0, 0x11
    slli x21, x21, 12           # x21 = 0x00011000
    
    addi x22, x0, 0x22  
    slli x22, x22, 12           # x22 = 0x00022000
    
    addi x23, x0, 0x44
    slli x23, x23, 12           # x23 = 0x00044000
    
    # 构造 0x880 通过移位
    addi x24, x0, 0x44          # x24 = 0x44
    slli x24, x24, 5            # x24 = 0x880
    slli x24, x24, 8            # x24 = 0x00088000
    
    addi x25, x0, 0x11
    slli x25, x25, 8            # x25 = 0x00001100
    addi x25, x25, 0x100        # x25 = 0x00001200
    
    addi x26, x0, 0x22
    slli x26, x26, 8            # x26 = 0x00002200
    addi x26, x26, 0x200        # x26 = 0x00002400
    
    addi x27, x0, 0x44
    slli x27, x27, 8            # x27 = 0x00004400
    addi x27, x27, 0x400        # x27 = 0x00004800
    
    # 构造 0x888 通过移位和加法
    addi x28, x0, 0x44          # x28 = 0x44
    slli x28, x28, 5            # x28 = 0x880
    addi x28, x28, 8            # x28 = 0x888
    slli x28, x28, 8            # x28 = 0x00088800
    
    # 构造 0xFFF 通过加法和移位
    lui x29, 1                  # x29 = 0x00001000
    addi x29, x29, -1           # x29 = 0x00000FFF
    
    addi x30, x0, -1            # x30 = 0xFFFFFFFF
    
    lui x31, 0xFFFFF            # x31 = 0xFFFFF000
    srli x31, x31, 1            # x31 = 0x7FFFF800
    
    # ==================== 第三阶段：寄存器间运算测试 ====================
    
    # 测试算术运算
    add x10, x1, x2             # a0 = x1 + x2
    sub x11, x3, x1             # a1 = x3 - x1  
    and x12, x1, x3             # a2 = x1 & x3
    or x13, x1, x2              # a3 = x1 | x2
    xor x14, x1, x2             # a4 = x1 ^ x2
    
    # 测试移位运算
    addi x15, x0, 2             # 设置移位量
    sll x16, x1, x15            # x16 = x1 << 2
    srl x17, x3, x15            # x17 = x3 >> 2 (逻辑右移)
    sra x18, x30, x15           # x18 = x30 >> 2 (算术右移)
    
    # ==================== 第四阶段：边界值测试 ====================
    
    # 测试最大值
    lui x19, 0x7FFFF            # x19 = 0x7FFFF000
    srli x19, x19, 1            # x19 = 0x3FFFF800
    addi x19, x19, 0x7FF        # x19 = 0x3FFFFFFF
    
    lui x20, 0x80000            # x20 = 0x80000000 (最小负数)
    addi x21, x0, -1            # x21 = 0xFFFFFFFF (-1)
    
    # 边界值运算
    add x22, x19, x0            # 保持最大值
    addi x23, x20, -1           # 下溢测试
    addi x24, x19, 1            # 上溢测试
    
    # ==================== 第五阶段：ABI 寄存器特性测试 ====================
    
    # 测试临时寄存器 (t0-t6)
    addi x5, x0, 100            # t0 = 100
    addi x6, x5, 200            # t1 = t0 + 200
    addi x7, x6, 300            # t2 = t1 + 300
    
    # 测试保存寄存器 (s0-s11) - 使用小立即数
    addi x8, x0, 0x100          # s0 = 0x100
    slli x8, x8, 4              # s0 = 0x1000
    addi x9, x8, 0x200          # s1 = s0 + 0x200
    slli x9, x9, 3              # s1 = (s0 + 0x200) * 8 = 0x1800
    add x18, x9, x8             # s2 = s1 + s0
    
    # 测试参数/返回值寄存器 (a0-a7)
    addi x10, x0, 1             # a0 = 1
    addi x11, x10, 2            # a1 = a0 + 2
    add x12, x11, x10           # a2 = a1 + a0
    
    # 测试特殊寄存器
    addi x2, x2, -16            # sp 栈指针调整
    addi x3, x3, 0              # gp 全局指针（保持原值）
    addi x4, x4, 0              # tp 线程指针（保持原值）
    
    # 加载返回地址的正确方式
    lui x1, 0x00000             # ra 高位
    addi x1, x1, 0              # ra 低位，实际跳转目标
    
    # ==================== 第六阶段：复杂依赖测试 ====================
    
    # 长依赖链测试
    add x1, x0, x0              # x1 = 0
    addi x1, x1, 1              # x1 = 1
    addi x2, x0, 1              # 移位量 = 1
    sll x3, x1, x2              # x3 = x1 << 1 = 2
    add x4, x3, x1              # x4 = 2 + 1 = 3
    sll x5, x4, x2              # x5 = 3 << 1 = 6
    add x6, x5, x4              # x6 = 6 + 3 = 9
    
    # 寄存器轮换测试
    add x7, x1, x0              # x7 = x1
    add x8, x3, x0              # x8 = x3  
    add x9, x4, x0              # x9 = x4
    add x10, x5, x0             # x10 = x5
    add x11, x7, x8             # x11 = x7 + x8
    add x12, x9, x10            # x12 = x9 + x10
    add x13, x11, x12           # x13 = x11 + x12
    
    # ==================== 第七阶段：最终验证模式 ====================
    
    # 创建最终校验模式 - 使用小立即数构造大数
    lui x28, 0xDEAD0            # x28 = 0xDEAD0000
    addi x28, x28, 2047        
    slli x28, x28, 4           
    
    lui x29, 0xCAFE0            # x29 = 0xCAFE0000
    addi x29, x29, 2047      
    slli x29, x29, 4         
    
    # 交叉验证
    xor x30, x28, x29           # 异或验证
    add x31, x28, x29           # 求和验证