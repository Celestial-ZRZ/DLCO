# 有符号 32 位整数冒泡排序
.text
main:
    lw   t0, 0(x0)         # 元素个数 n 存在字节地址 0
    addi a1, x0, 1
    addi a0, x0, 4         # 第一个元素的字节地址
    bge  a1, t0, exit      # 空数组和单元素数组已经有序
    add  a2, t0, x0

outer_loop:
    addi a3, x0, 0         # j 从 0 开始
    sub  t1, a2, a1        # 本轮比较 a2 - 1 对相邻元素
inner_loop:
    slli a4, a3, 2
    add  a4, a4, a0
    lw   a6, 0(a4)
    lw   a7, 4(a4)
    bge  a7, a6, no_swap   # 按有符号数升序排列
    sw   a7, 0(a4)
    sw   a6, 4(a4)
no_swap:
    addi a3, a3, 1
    blt  a3, t1, inner_loop
    sub  a2, a2, a1        # 最大元素已归位，缩短下一轮
    bne  a2, a1, outer_loop
exit:
    ecall
