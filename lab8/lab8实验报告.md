# **实验** 8：**流水线** **CPU** 设计与测试

<span style="font-size:1.3em;"> 241502006 赵睿哲</span>

-----

## 1.转发检测模块设计

### 1.1 实验整体方案设计

### 1.1.1 顶层设计模块图

利用两个相同的旁路选择模块，分别将 EX 段的两个源寄存器号与 M 段、WB 段的目的寄存器号进行比较，结合相应的寄存器写使能信号，判断是否需要进行数据转发，并生成对应的转发控制信号。

### 1.1.2 输入输出引脚定义

输入信号

- EX.rs1：执行阶段指令的第一个源寄存器号，宽度为 5 位
- EX.rs2：执行阶段指令的第二个源寄存器号，宽度为 5 位
- M.rd：访存阶段指令的目的寄存器号，宽度为 5 位
- M.RegWr：访存阶段指令的寄存器堆写使能控制信号，高电平有效
- WB.rd：写回阶段指令的目的寄存器号，宽度为 5 位
- WB.RegWr：写回阶段指令的寄存器堆写使能控制信号，高电平有效

输出信号

- BusAFW：操作数 A 的转发选择控制信号，宽度为 2 位，00 表示无需转发，01 表示转发 M 段的运算结果，10 表示转发 WB 段的写回数据
- BusBFW：操作数 B 的转发选择控制信号，宽度为 2 位，00 表示无需转发，01 表示转发 M 段的运算结果，10 表示转发 WB 段的写回数据

### 1.2 实验原理图和电路图

### 1.2.1 实验原理图

略

### 1.2.2 电路图

![1](.\pictures\1.png)

![2](.\pictures\2.png)

### 1.3 实验数据仿真测试图

![3](.\pictures\3.png)

### 1.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 2. 阻塞检测模块设计

### 2.1 实验整体方案设计

### 2.1.1 顶层设计模块图

首先利用源寄存器译码模块，根据指令的操作码判断当前指令是否需要读取源寄存器 Rs1 和 Rs2。然后利用比较器判断源寄存器号是否与 EX 段的目的寄存器号相等，结合 EX 段的 MemtoReg 信号，判断是否需要进行流水线阻塞。

### 2.1.2 输入输出引脚定义

输入信号

- IF.opcode：待检测指令的操作码，用于判断指令是否需要读取源寄存器，宽度为 7 位
- IF.rs1：待检测指令的第一个源寄存器号，宽度为 5 位
- IF.rs2：待检测指令的第二个源寄存器号，宽度为 5 位
- EX.rd：执行阶段指令的目的寄存器号，宽度为 5 位
- EX.MemtoReg：执行阶段指令的寄存器写回数据来源选择信号，0 表示 ALU 运算结果，1 表示数据存储器读取结果

输出信号

- Stall：流水线阻塞控制信号，当检测到 Load-Use 数据冒险时置为 1，高电平有效

### 2.2 实验原理图和电路图

### 2.2.1 实验原理图

略

### 2.2.2 电路图

![4](.\pictures\4.png)

![5](.\pictures\5.png)

### 2.3 实验数据仿真测试图

![6](.\pictures\6.png)

### 2.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 3.跳转检测模块设计

### 3.1 实验整体方案设计

### 3.1.1 顶层设计模块图

利用一个八选一多路选择器和两个非门，根据 M 段的分支跳转控制信号 BandJ、ALU 运算结果的最低位 Result0 和零标志信号 Zero，判断当前指令是否需要进行跳转，并生成下地址选择控制信号 PCsrc。

### 3.1.2 输入输出引脚定义

输入信号

- M.BandJ：访存阶段的分支跳转控制信号，用于区分不同类型的分支和跳转指令，宽度为 3 位
- M.Result0：访存阶段 ALU 运算结果的最低位，用于判断两个操作数的大小关系，宽度为 1 位
- M.Zero：访存阶段 ALU 的零标志信号，用于判断两个操作数是否相等，相等时为 1，宽度为 1 位

输出信号

- PCsrc：下地址选择控制信号，0 表示顺序执行，1 表示跳转至目标地址，宽度为 1 位

### 3.2 实验原理图和电路图

### 3.2.1 实验原理图

略

### 3.2.2 电路图

![7](.\pictures\7.png)

### 3.3 实验数据仿真测试图

![8](.\pictures\8.png)

### 3.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 4.流水段寄存器设计

### 4.1 实验整体方案设计

### 4.1.1 顶层设计模块图

采用统一的流水段寄存器模块实现 IF/ID、ID/EX、EX/M 和 M/WB 四个流水段寄存器。将需要传递的信号分为控制信号、寄存器编号与标志信号以及数据信号三部分，利用寄存器和多路选择器实现数据的写入、保持和清零功能，各流水段根据实际需要连接相应的输入输出引脚。

### 4.1.2 输入输出引脚定义

输入信号

- CLK：时钟信号，下降沿触发
- CLR：流水段寄存器清零控制信号，高电平有效
- WE：流水段寄存器写使能控制信号，高电平有效
- Halt：程序中止控制信号，高电平有效
- ALUctr：ALU 运算控制信号，宽度为 4 位
- ALUASrc：ALU 输入端 A 的选择信号，宽度为 1 位
- ALUBSrc：ALU 输入端 B 的选择信号，宽度为 2 位
- BandJ：分支跳转控制信号，宽度为 3 位
- MemOp：数据存储器读写操作及数据长度控制信号，宽度为 3 位
- MemWr：数据存储器写使能控制信号，高电平有效
- RegWr：寄存器堆写使能控制信号，高电平有效
- MemtoReg：寄存器堆写入数据来源选择信号，宽度为 1 位
- RD：目的寄存器号，宽度为 5 位
- RS1、RS2：两个源寄存器号，宽度均为 5 位
- Zero：ALU 运算结果的零标志信号，宽度为 1 位
- PC：当前指令的地址，宽度为 32 位
- IR：当前指令的机器码，宽度为 32 位
- BusA、BusB：寄存器堆读取的两个操作数，宽度均为 32 位
- Imm：立即数扩展器产生的立即数，宽度为 32 位
- Result：ALU 运算结果，宽度为 32 位
- PCTarget：分支或跳转指令的目标地址，宽度为 32 位
- Dout：数据存储器读取的数据，宽度为 32 位

输出信号

- Halto、ALUctro、ALUASrco、ALUBSrco、BandJo、MemOpo、MemWro、RegWro、MemtoRego：流水段寄存器保存的控制信号
- RDo、RS1o、RS2o、Zeroo：流水段寄存器保存的寄存器编号及零标志信号
- PCo、IRo、BusAo、BusBo、Immo、Resulto、PCTargeto、Douto：流水段寄存器保存的数据信号

### 4.2 实验原理图和电路图

### 4.2.1 实验原理图

略

### 4.2.2 电路图

![9](.\pictures\9.png)

### 4.3 实验数据仿真测试图

![10](.\pictures\10.png)

### 4.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 5. 流水线 CPU 整体设计

### 5.1 实验整体方案设计

### 5.1.1 顶层设计模块图

在单周期 CPU 的基础上，将指令的执行过程划分为取指（IF）、译码（ID）、执行（EX）、访存（M）和写回（WB）五个阶段，并在相邻流水段之间加入流水段寄存器，保存各阶段产生的数据及控制信号。同时添加转发检测模块、阻塞检测模块和跳转检测模块，解决流水线执行过程中产生的数据冒险和控制冒险。最后添加流水控制模块和性能统计模块，实现断点调试、程序中止及运行性能统计等功能。

### 5.1.2 输入输出引脚定义

输入信号

- Init Addr：程序执行的起始地址，复位时用于初始化 PC 寄存器，宽度为 32 位
- ReSet：复位控制信号，用于初始化 PC 寄存器、清空流水段寄存器、数据存储器及性能计数器，高电平有效
- BP.PC：断点地址，用于指定程序暂停执行时的 PC 值，宽度为 32 位
- BPEn：断点使能控制信号，高电平有效，当 PC 值与断点地址相等时暂停流水线的执行
- clk：时钟信号，用于控制流水线各阶段的同步执行

输出信号

- WB.PC：写回阶段指令对应的 PC 值，宽度为 32 位
- WB.BusW：写回阶段写入寄存器堆的数据，宽度为 32 位
- Cycles：程序执行的总时钟周期数，宽度为 16 位
- halt：程序中止信号，当 ecall 指令到达写回阶段时置为 1，高电平有效

流水调试信号

- IF.PC：取指阶段指令对应的 PC 值，宽度为 32 位
- ID.PC：译码阶段指令对应的 PC 值，宽度为 32 位
- EX.PC：执行阶段指令对应的 PC 值，宽度为 32 位
- M.PC：访存阶段指令对应的 PC 值，宽度为 32 位
- WB.PC：写回阶段指令对应的 PC 值，宽度为 32 位

程序运行性能统计信号

- 总周期数：程序执行过程中消耗的时钟周期总数，宽度为 16 位
- 阻塞次数：程序执行过程中发生的流水线阻塞次数，宽度为 16 位
- 冲刷次数：程序执行过程中发生的流水线冲刷次数，宽度为 16 位
- 跳转指令数：程序执行过程中无条件跳转指令的执行次数，宽度为 16 位
- 分支指令数：程序执行过程中条件分支指令的执行次数，宽度为 16 位
- RS1转发次数：第一个源操作数发生数据转发的次数，宽度为 16 位
- RS2转发次数：第二个源操作数发生数据转发的次数，宽度为 16 位

### 5.2 实验原理图和电路图

### 5.2.1 实验原理图

![11](.\pictures\11.png)

### 5.2.2 电路图

![12](.\pictures\12.png)

### 5.3 实验数据仿真测试图

![13](.\pictures\13.png)

### 5.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 6. 测试程序优化验证

### 6.1 实验整体方案设计

### 6.1.1 顶层设计模块图

本实验采用上一实验中设计的五级流水线 CPU，保持硬件电路结构不变，通过修改累加和程序中的循环结构及分支判断条件，减少程序执行过程中跳转指令的执行次数，并对比优化前后的总时钟周期数、阻塞次数、冲刷次数以及数据转发次数，分析程序优化对流水线 CPU 运行性能的影响。

### 6.1.2 输入输出引脚定义

同实验5

### 6.2 实验原理图和电路图

### 6.2.1 实验原理图

同实验5

### 6.2.2 电路图

同实验5

### 6.3 实验数据仿真测试图

**优化前**

![14](.\pictures\14.png)

![15](.\pictures\15.png)

**优化后**

![16](.\pictures\16.png)

### 6.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 7. 结构优化设计

### 7.1 实验整体方案设计

### 7.1.1 顶层设计模块图

在原有五级流水线 CPU 的基础上，将跳转检测模块由 M 段提前至 EX 段，减少发生控制冒险时需要冲刷的流水段数量。同时对转发检测模块进行优化，根据指令的操作码判断是否需要读取相应的源寄存器，避免产生不必要的数据转发。最后分别利用累加和程序及冒泡排序程序验证优化后流水线 CPU 的功能及运行性能。

### 7.1.2 输入输出引脚定义

优化后的流水线 CPU 输入输出引脚与原流水线 CPU 基本相同，主要修改及新增的信号如下。

- Stop：程序执行结束标志信号，当程序执行结束时置为 1，高电平有效
- EX.opcode：执行阶段指令的操作码，用于判断当前指令是否需要读取相应的源寄存器，宽度为 7 位
- EX.BandJ：执行阶段的分支跳转控制信号，宽度为 3 位
- EX.Result0：执行阶段 ALU 运算结果的最低位，宽度为 1 位
- EX.Zero：执行阶段 ALU 运算结果的零标志信号，宽度为 1 位

### 7.2 实验原理图和电路图

### 7.2.1 实验原理图

同实验5

### 7.2.2 电路图

![17](.\pictures\17.png)

![18](.\pictures\18.png)

![19](.\pictures\19.png)

### 7.3 实验数据仿真测试图

![20](.\pictures\20.png)

![21](.\pictures\21.png)

### 7.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 8.线下验收表格

<div lang="zh-CN" style="max-width:467.55pt;margin:0 auto;color:#000;background:#fff">
<p align="center" style="text-align:center;margin:0 0 0 21pt;font:normal 14pt/1.5 SimSun,宋体,serif;break-after:avoid">实验八 线下验收表</p>
<p align="left" style="text-align:left;margin:0 0 2pt 21pt;font:normal 14pt/1.5 SimSun,宋体,serif;break-after:avoid">一、官方指令集验证</p>
<div style="overflow-x:auto">
<table border="1" cellpadding="0" cellspacing="0" style="display:table;width:100%;min-width:610px;max-width:467.55pt;margin:0 auto;table-layout:fixed;border-collapse:collapse;border:0.5pt solid #000;background:#fff;color:#000;font:normal 9pt/1.52 Arial,SimSun,宋体,sans-serif;font-variant-numeric:tabular-nums">
  <colgroup>
    <col style="width:4.427334%">
    <col style="width:11.538873%">
    <col style="width:6.651695%">
    <col style="width:7.646241%">
    <col style="width:3.892632%">
    <col style="width:9.752968%">
    <col style="width:19.709122%">
    <col style="width:18.190568%">
    <col style="width:18.190568%">
  </colgroup>
  <thead>
    <tr style="height:43.55pt;break-inside:avoid;background:#fff">
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">序号</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">测试指令</th>
      <th scope="col" colspan="2" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">x1寄存器</th>
      <th scope="col" colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">x3寄存器</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">时钟周期总数</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">阻塞次数</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-family:Times New Roman,SimSun,宋体,serif;font-weight:bold;background:#fff;line-height:1.6">冲刷次数</th>
    </tr>
  </thead>
  <tbody>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">1</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">add</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000010</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">493</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">2</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">addi</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000021</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">252</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.75pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">3</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">and</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">11111111</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">513</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">4</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">andi</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00FF00FF</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">208</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">5</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">auipc</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">61</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">3</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">6</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">beq</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">341</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">27</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">7</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">bge</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000018</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">377</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">36</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">8</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">bgeu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000018</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">402</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">36</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">9</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">blt</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">341</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">27</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">10</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">bltu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">366</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">27</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">11</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">bne</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">345</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">29</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">12</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">jal</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">57</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">3</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">13</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">jalr</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000007</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">137</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">13</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">14</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lb</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00002000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">257</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">15</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lbu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00002000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">257</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">16</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lh</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00002000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">269</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">17</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lhu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00002000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">276</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">18</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lui</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">FFFFF800</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000006</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">63</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">1</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">19</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">lw</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00002000</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">279</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:21.2pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">20</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">or</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">11111111</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">516</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">21</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">ori</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00FF00FF</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">215</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">22</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sb</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000001</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">452</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">13</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">23</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sh</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00003001</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">505</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">13</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">24</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sll</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000400</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">521</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">25</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">slli</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000021</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">251</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">26</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">slt</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000010</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">487</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
  </tbody>
  <tbody style="break-before:page">
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">27</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">slti</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00FF00FF</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">247</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">28</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sltiu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00FF00FF</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">247</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">29</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sltu</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000010</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">487</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">30</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sra</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000400</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">540</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">31</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">srai</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000021</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">266</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">32</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">srl</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000400</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">534</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">33</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">srli</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000021</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">260</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">34</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sub</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000010</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000025</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">485</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">35</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">sw</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">12233001</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">512</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">13</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">36</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">xor</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">11111111</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">515</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">16</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif;white-space:nowrap">37</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">xori</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">00FF00FF</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;white-space:nowrap">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">217</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">0</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">7</td>
    </tr>
  </tbody>
  <tbody style="break-inside:avoid">
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font-size:10.5pt;font-weight:bold">C-Test C语言测试程序执行结果</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif">1</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">b-sort.c</td>
      <td colspan="3" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left;padding-top:1.6pt;padding-bottom:1.6pt;line-height:1.55;overflow-wrap:break-word">指令存储器加载： b-sort-riscv32-npc.bin-logisim-inst.txt，<br>数据存储器分别加载： b-sort-riscv32-npc.bin-logisim-data0.txt ~<br>b-sort-riscv32-npc.bin-logisim-data3.txt</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="3" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">程序执行周期数：</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">2076</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">排序正确</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">阻塞 190 次</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">冲刷 267 次</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">程序执行结果，数据存储器地址 M[0x90-0xDC]中的数据排列结果：</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font:normal 9pt/1.55 Consolas,Courier New,monospace;word-spacing:2.35em;white-space:nowrap;padding-top:1.6pt;padding-bottom:1.6pt">00000000 00000032 00000046 000000AA 000003E8<br>000005DC 00001F40 00002AF8 00004E20 00015F90<br>000186A0 0001D4C0 0002BF20 00061A80 0013D620<br>002DC6C0 005B8D80 09896800 0B532B80 53724E00</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
    </tr>
  </tbody>
  <tbody style="break-inside:avoid">
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center;font-family:Times New Roman,serif">2</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">q-sort.c</td>
      <td colspan="3" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left;padding-top:1.6pt;padding-bottom:1.6pt;line-height:1.55;overflow-wrap:break-word">指令存储器加载： q-sort-riscv32-npc.bin-logisim-inst.txt，<br>数据存储器分别加载： q-sort-riscv32-npc.bin-logisim-data0.txt ~<br>q-sort-riscv32-npc.bin-logisim-data3.txt</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="3" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">程序执行周期数：</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">1253</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">排序正确</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">阻塞 14 次</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">冲刷 118 次</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:left">程序执行结果，数据存储器地址 M[0x314-0x360]中的数据排列结果：</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="6" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center;font:normal 9pt/1.55 Consolas,Courier New,monospace;word-spacing:2.35em;white-space:nowrap;padding-top:1.6pt;padding-bottom:1.6pt">00000000 00000032 00000046 000000AA 000003E8<br>000005DC 00001F40 00002AF8 00004E20 00015F90<br>000186A0 0001D4C0 0002BF20 00061A80 0013D620<br>002DC6C0 005B8D80 09896800 0B532B80 53724E00</td>
    </tr>
    <tr style="height:22.3pt;break-inside:avoid;background:#fff">
      <td align="center" style="border:0.5pt solid #000;padding:0 3pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td colspan="2" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;vertical-align:middle;text-align:center">&nbsp;</td>
    </tr>
  </tbody>
</table>
</div>
</div>

<div style="page-break-after: always;"></div>

## 思考题

### 1

对于部分不需要读取 rs1 或 rs2 的指令，其对应字段可能为立即数的一部分。当该字段恰好与前序指令的目的寄存器号相同时，会产生错误的转发信号，导致转发次数的统计结果偏大。

一般不会导致程序执行错误，因为后续的多路选择器会根据控制信号选择正确的操作数，未使用的源寄存器数据不会参与实际运算。

可以增加源寄存器译码模块，根据操作码 OP 判断当前指令是否需要读取 rs1 和 rs2，并将判断结果作为转发检测的使能信号。该修改对于保证程序执行的正确性不是必需的，但对于提高转发次数的统计准确性及减少不必要的电路翻转具有一定意义。

被阻塞的指令在阻塞期间不能产生有效转发。由于阻塞时控制信号被清零，即使寄存器编号匹配并产生了转发选择信号，也不会产生有效的运算及写回结果。解除阻塞后，该指令正常进入 EX 段，此时可以进行有效转发。

### 2

可以将跳转检测迁移至 ID 段执行。

在 ID 段已经获得指令操作码、功能码、立即数及寄存器堆读取的数据，可以增加独立的比较器和加法器，分别用于判断分支条件和计算跳转目标地址，并将判断结果直接送至取指部件。

迁移后，当分支预测失败时，只需要冲刷 IF 段的一条指令，控制冒险产生的开销由两个时钟周期减少至一个时钟周期。

但由于 ID 段读取的源操作数可能与前序指令存在数据相关，因此需要增加针对 ID 段的旁路转发及阻塞检测逻辑。当所需数据尚未产生时，还需要暂停流水线。此外，增加比较器、加法器及转发逻辑会延长 ID 段的组合逻辑延迟，可能降低 CPU 的最高时钟频率。

因此，该方案在功能上具有可行性，但需要综合考虑控制冒险开销、数据冒险开销及 CPU 时钟周期的变化。

### 3

三种情况下的程序执行性能统计如下。

| 性能统计项目 | 优化前 | 程序优化后 | 结构优化后 |
| :----------: | :----: | :--------: | :--------: |
|   总周期数   |  710   |    609     |    510     |
|   阻塞次数   |   1    |     1      |     1      |
|   冲刷次数   |  100   |     99     |     99     |
| RS1转发次数  |   4    |     4      |     4      |
| RS2转发次数  |   1    |    101     |    101     |
|  分支指令数  |  101   |    101     |    101     |
|  跳转指令数  |   99   |     0      |     0      |

（1）总周期数

程序优化后删除了循环中的无条件跳转指令，减少了实际执行的指令数量及流水线冲刷次数，总周期数由 710 减少至 609。

结构优化后将跳转检测由 M 段提前至 EX 段，每次冲刷减少一个时钟周期的开销，共减少 99 个时钟周期，因此总周期数为 510。

（2）阻塞次数

三种情况下均在程序开始时执行 lw 指令读取参数 n，紧随其后的 beq 指令需要立即使用读取的数据，产生一次 Load-Use 数据冒险，因此阻塞次数均为 1，统计结果正确。

（3）RS1 转发次数

三种情况下 RS1 转发次数均为 4。由于阻塞时仅将控制信号清零，源寄存器编号仍可能参与转发检测，因此插入的气泡也可能产生转发选择信号，使统计次数大于实际有效转发次数。可以增加流水段有效标志位，仅对有效指令产生的转发信号进行统计。

（4）RS2 转发次数

优化前 RS2 转发次数为 1，主要发生在循环变量初始化后第一次执行 add 指令时。

程序优化后，addi 指令修改循环变量 a2，紧随其后的 bgeu 指令需要使用更新后的 a2 作为第二个源操作数，因此每次循环均增加一次 RS2 转发，共增加 100 次，RS2 转发次数为 101。

（5）分支和跳转指令执行次数

三种情况下均执行一次 beq 指令和 100 次 bgeu 指令，因此分支指令数均为 101。

优化前除最后一次循环外，每次循环均执行一次 jal 指令，因此跳转指令数为 99。优化后删除了 jal 指令，跳转指令数为 0，统计结果正确。

（6）平均 CPI 计算

优化前，程序初始化部分执行 4 条指令，前 99 次循环每次执行 4 条指令，最后一次循环执行 2 条指令，结束部分执行 4 条指令。

$$
N_1=4+99\times4+2+4=406
$$

$$
CPI_1=\frac{710}{406}\approx1.749
$$

程序优化后，每次循环执行 3 条指令，共循环 100 次。

$$
N_2=4+100\times3+4=308
$$

$$
CPI_2=\frac{609}{308}\approx1.977
$$

结构优化后，程序执行的指令数量保持不变。

$$
N_3=308
$$

$$
CPI_3=\frac{510}{308}\approx1.656
$$

|    对比项目    | 优化前 | 程序优化后 | 结构优化后 |
| :------------: | :----: | :--------: | :--------: |
| 实际执行指令数 |  406   |    308     |    308     |
|    总周期数    |  710   |    609     |    510     |
|    平均 CPI    | 1.749  |   1.977    |   1.656    |

虽然程序优化后的平均 CPI 有所增大，但由于实际执行的指令数量减少，总执行时间仍然缩短。

（7）提升程序执行效率的方法

- 调整指令执行顺序，在 lw 和 beq 指令之间插入与其无数据相关的初始化指令，消除 Load-Use 数据冒险。
- 采用循环展开的方法，在一次循环中完成多次累加，减少分支指令的执行次数。
- 采用动态分支预测，减少循环过程中分支预测失败产生的流水线冲刷。
- 将跳转检测提前至 ID 段，进一步减少控制冒险产生的时钟周期开销。
- 使用多个寄存器分别保存部分累加结果，减少连续累加指令之间的数据相关。

### 4

在原流水线 CPU 中增加异常检测模块、异常处理控制模块、异常程序计数器 EPC 和异常原因寄存器 Cause。

（1）非法指令异常

在 ID 段增加非法指令检测逻辑，根据 opcode、funct3 和 funct7 判断当前指令是否属于 CPU 支持的指令类型。当指令编码不合法时，将非法指令异常信号 Illegal 置为 1，并禁止该指令产生有效的控制信号。

（2）运算结果溢出异常

在 EX 段增加有符号运算溢出检测逻辑。设两个操作数的符号位分别为 A[31] 和 B[31]，运算结果的符号位为 Result[31]。

加法溢出判断条件为

$$
OF_{add}=\overline{A[31]\oplus B[31]}
\land(A[31]\oplus Result[31])
$$

减法溢出判断条件为

$$
OF_{sub}=(A[31]\oplus B[31])
\land(A[31]\oplus Result[31])
$$

当需要检测溢出的有符号加减法运算满足上述条件时，将溢出异常信号 Overflow 置为 1。该功能属于对原 RV32I 指令集的扩展。

（3）异常类型标识及处理

可以自行定义异常类型编码如下。

| Cause |     异常类型     |
| :---: | :--------------: |
|  00   |      无异常      |
|  01   |   非法指令异常   |
|  10   | 运算结果溢出异常 |

当发生异常时，将异常指令对应的 PC 保存至 EPC，将异常类型编码保存至 Cause，禁止异常指令对寄存器堆和数据存储器进行写操作，同时清除该指令及其后续指令，允许其前面的指令正常执行结束。

在 PC 输入端增加异常处理程序入口地址选择逻辑，当异常信号有效时，将 PC 设置为异常处理程序的入口地址，根据 Cause 中保存的异常类型执行相应的处理程序。

当多个流水段同时检测到异常时，优先处理程序执行顺序中靠前的有效指令产生的异常，避免错误路径上的指令引发异常。

### 5

可以增加分支历史表 BHT 和分支目标缓冲器 BTB，利用分支指令上一次的实际跳转结果预测下一次的跳转情况。

在 BHT 中为每个表项设置一个预测位，初始值为 0。利用分支指令 PC 的部分地址位作为索引，读取对应的预测位，并通过 BTB 获取跳转目标地址。

| 预测位 | 预测结果 | 下条指令地址 |
| :----: | :------: | :----------: |
|   0    |  不跳转  |     PC+4     |
|   1    |   跳转   |   PCTarget   |

在 IF 段查询分支预测表，当 BTB 命中且预测位为 1 时，选择预测的跳转目标地址，否则顺序取指。将预测结果随指令通过流水段寄存器传递至 EX 段。

在 EX 段得到实际跳转结果后，将其与预测结果进行比较。若预测正确，则流水线继续正常执行；若预测错误，则清除 IF、ID 段中的错误指令，并将 PC 修改为正确的下条指令地址。

同时根据实际跳转结果更新 BHT 中对应的预测位，实际发生跳转时置为 1，未发生跳转时置为 0。

| 当前预测位 | 实际跳转结果 | 更新后的预测位 | 预测结果 |
| :--------: | :----------: | :------------: | :------: |
|     0      |      0       |       0        |   正确   |
|     0      |      1       |       1        |   错误   |
|     1      |      0       |       0        |   错误   |
|     1      |      1       |       1        |   正确   |

对于本实验优化后的累加和程序，循环中的 bgeu 指令共执行 100 次，前 99 次发生跳转，最后一次不跳转。在预测位初始为 0、无表项冲突的情况下，仅第一次和最后一次预测错误，预测准确率为

$$
P=\frac{100-2}{100}\times100\%=98\%
$$

因此可以将该循环分支产生的冲刷次数由 99 次减少至 2 次，有效降低控制冒险产生的时钟周期开销。

### 6

高级流水线设计主要通过开发指令级并行性（ILP），使处理器能够在一个时钟周期内发射多条指令，提高指令吞吐率，使平均 CPI 可以小于 1。

**（1）静态多发射处理器**

由编译器在编译阶段分析指令之间的相关性及资源冲突，将能够并行执行的指令组成发射包，由处理器同时发射到不同的功能部件执行。其硬件结构较简单，但对编译器的优化能力要求较高，典型代表为超长指令字处理器（VLIW）。

**（2）动态多发射处理器**

由处理器硬件在程序运行时动态分析指令之间的相关性，根据操作数就绪情况及功能部件的空闲情况，选择多条能够并行执行的指令同时发射。可结合动态调度、寄存器重命名和推测执行等技术提高指令级并行度，但硬件结构较复杂，典型代表为乱序超标量处理器。

<div style="page-break-after: always;"></div>
