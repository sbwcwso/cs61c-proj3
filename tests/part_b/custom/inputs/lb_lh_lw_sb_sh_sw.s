# 初始化测试内存区域 (0x1000 开始，32字节对齐)
li a0, 0x1000

# 初始化测试数据到内存
li t0, 0x12345678
sw t0, 0(a0)       # 在0x1000存储0x12345678
li t0, 0xABCDEF00  
sw t0, 4(a0)       # 在0x1004存储0xABCDEF00
li t0, 0x7F807F01
sw t0, 8(a0)       # 在0x1008存储0x7F807F01
li t0, 0xFFFFFFFF
sw t0, 12(a0)      # 在0x100C存储0xFFFFFFFF
li t0, 0x11111111
sw t0, 16(a0)      # 在0x1010存储0x11111111
li t0, 0x22222222
sw t0, 20(a0)      # 在0x1014存储0x22222222

# 测试 lb (加载有符号字节) - 只使用对齐地址
lb s0, 0(a0)       
lb s0, 4(a0)       
lb s0, 8(a0)       
lb s0, 12(a0)      

# 测试 lh (加载有符号半字) - 只使用对齐地址
lh s1, 0(a0)
lh s1, 4(a0)
lh s1, 8(a0) 
lh s1, 12(a0) 

# 测试 lw (加载字) - 只使用对齐地址
lw t0, 0(a0)
lw t0, 4(a0)
lw t0, 8(a0)
lw t0, 12(a0)

# 测试 sb (存储字节) - 只使用对齐地址
li t1, 0x99
sb t1, 16(a0)      # 在0x1010存储0x99 -> 0x11111199
li t1, 0x66
sb t1, 20(a0)      # 在0x1014存储0x66 -> 0x22222266

# 测试 sh (存储半字) - 只使用对齐地址
li s0, 0xAAAA
sh s0, 24(a0)      # 在0x1018存储0xAAAA
li s1, 0x5555
sh s1, 28(a0)      # 在0x101C存储0x5555

# 测试 sw (存储字) - 只使用对齐地址
li s0, 0xDEADBEEF
sw s0, 32(a0)      # 在0x1020存储0xDEADBEEF
li s1, 0xCAFEBABE
sw s1, 36(a0)      # 在0x1024存储0xCAFEBABE

# 验证存储结果
lb s0, 16(a0)
lb s0, 20(a0) 
lh s0, 24(a0) 
lh s0, 28(a0) 
lw s0, 32(a0) 
lw s0, 36(a0) 
