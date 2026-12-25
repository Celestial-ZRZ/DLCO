# **实验** 6：**单周期** **CPU** 设计与测试

<span style="font-size:1.3em;"> 241502006 赵睿哲</span>

-----

## 1.控制器设计实验

### 1.1 实验整体方案设计

### 1.1.1 顶层设计模块图

先利用比较器将各类指令分类，然后利用卡诺图和分组的方式计算各个输出值。

### 1.1.2 输入输出引脚定义

输入信号

- opcode：指令代码中的操作码
- funct3、funct7：三位功能码、七位功能码

 输出信号

- ExtOp：立即数产生器的控制信号，根据指令类型赋值，宽度为 3 位
- ALUASrc：ALU 输入端 A 的选择信号，0：R[Rs1]，1：PC
- ALUBSrc：ALU 输入端 B 的选择信号，宽度为 2 位，00：R[Rs2]，01：4，10：imm
- ALUctr：ALU 控制信号，根据指令操作码和功能码赋值，宽度为 4 位
- MemOp：数据存储器读写操作以及字节长度控制信号，宽度为 3 位
- RegWr：寄存器堆写使能控制信号，根据指令类型在相应的执行阶段来赋值，高电平有效
- MemWr：数据存储器写使能控制信号，高电平有效
- BandJ：用于分支跳转控制器的输入，生成下地址逻辑部件中控制信号 NPCASrc 和 NPCBSrc，宽度为 3 位
- MemtoReg：寄存器堆写入数据来源控制信号，0：ALU 运算结果，1：数据存储器读取输出
- NPCASrc：下地址逻辑中加法器输入端 A 的选择信号，0：PC，1：R[Rs1]
- NPCBSrc：下地址逻辑中加法器输入端 B 的选择信号，0：4，1：imm

### 1.2 实验原理图和电路图

### 1.2.1 实验原理图

根据各控制信号的功能及取值含义，可以直接推导出 RegWr、MemtoReg、MemWr、ALUASrc 和 ALUBSrc 的逻辑表达式，具体实现见电路图。

对于 ExtOp、MemOp 和 BandJ 等控制信号，其全部或部分位的取值仅与特定类型的指令有关。其中，MemOp 和 BandJ 还受到 funct3 的影响，因此可以结合 funct3，利用多路选择器实现相应的输出逻辑。

对于 ALUctr，首先按照指令类型进行分组，再分析各组内部控制信号的取值规律。组内的逻辑类似于 switch-case 结构，可以根据不同条件，通过多路选择器得到对应的输出值。

### 1.2.2 电路图

![1](.\pictures\1.png)

### 1.3 实验数据仿真测试图

![2](.\pictures\2.png)

### 1.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 2.单周期**CPU**设计实验

### 2.1 实验整体方案设计

### 2.1.1 顶层设计模块图

先添加 Halt 指令，然后再搭建整个 CPU。

### 2.1.2 输入输出引脚定义

输入信号

- Addr：数据要写入的地址
- Din：写入的数据
- MemOp：写入方式
- CLK：时钟
- CLR：复位信号
- WE：是否为写入

输出信号

- Dout：当前 Addr 以 MemOp 形式读出的值
- AlignErr：当前写入方式是否对齐

### 2.2 实验原理图和电路图

### 2.2.1 实验原理图

![3](.\pictures\3.png)

### 2.2.2 电路图

![4](.\pictures\4.png)

![5](.\pictures\5.png)

### 2.3 实验数据仿真测试图

![6](.\pictures\6.png)

![7](.\pictures\7.png)

### 2.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 3.累加和程序测试实验

### 3.1 实验整体方案设计

### 3.1.1 顶层设计模块图

本实验顶层设计即原理图

### 3.1.2 输入输出引脚定义

输入信号

- Addr：数据要写入的地址
- Din：写入的数据
- MemOp：写入方式
- CLK：时钟
- CLR：复位信号
- WE：是否为写入

输出信号

- Dout：当前 Addr 以 MemOp 形式读出的值
- AlignErr：当前写入方式是否对齐

### 3.2 实验原理图和电路图

### 3.2.1 实验原理图

同实验2。

### 3.2.2 电路图

同实验2。

### 3.3 实验数据仿真测试图

![8](.\pictures\8.png)

![9](.\pictures\9.png)

![10](.\pictures\10.png)

![11](.\pictures\11.png)

### 3.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 4.冒泡排序程序测试实验

### 4.1 实验整体方案设计

### 4.1.1 顶层设计模块图

本实验顶层设计即原理图

### 4.1.2 输入输出引脚定义

输入信号

- Addr：数据要写入的地址
- Din：写入的数据
- MemOp：写入方式
- CLK：时钟
- CLR：复位信号
- WE：是否为写入

输出信号

- Dout：当前 Addr 以 MemOp 形式读出的值
- AlignErr：当前写入方式是否对齐

### 4.2 实验原理图和电路图

### 4.2.1 实验原理图

同实验2。

### 4.2.2 电路图

同实验2。

### 4.3 实验数据仿真测试图

![12](.\pictures\12.png)

![13](.\pictures\13.png)

![14](.\pictures\14.png)

![15](.\pictures\15.png)

### 4.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 5.线下验收表格

<p align="center" style="margin:0 0 4pt;text-align:center;font:14pt/1.5 SimSun,serif;break-after:avoid">实验六 线下验收表</p>

<div style="overflow-x:auto">
<table border="1" cellspacing="0" cellpadding="4" style="display:table;width:100%;max-width:462.7pt;min-width:592px;margin:0 auto;border-collapse:collapse;table-layout:fixed;border:0.5pt solid #000;background:#fff;color:#000;font:9pt/1.7 Arial,SimSun,sans-serif">
  <colgroup>
    <col style="width:6.4837%">
    <col style="width:11.6598%">
    <col style="width:19.5267%">
    <col style="width:20.2075%">
    <col style="width:19.1809%">
    <col style="width:22.9414%">
  </colgroup>
  <thead>
    <tr style="height:43.55pt;background:#fff;break-inside:avoid">
      <th scope="col" align="center" style="width:6.4837%;box-sizing:border-box;border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">序号</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">测试指令</th>
      <th scope="col" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">x1寄存器输出值</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">x3寄存器输出值</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">x10寄存器输出值</th>
      <th scope="col" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle;font-family:Times New Roman,SimSun,serif;font-weight:bold;background:#fff">时钟周期数</th>
    </tr>
  </thead>
  <tbody>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">1</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">add</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000010</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">457</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">2</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">addi</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000021</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">234</td>
    </tr>
    <tr style="height:21.75pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">3</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">and</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">11111111</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">477</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">4</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">andi</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00FF00FF</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">190</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">5</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">auipc</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">51</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">6</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">beq</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">283</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">7</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">bge</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000018</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">301</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">8</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">bgeu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000018</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">326</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">9</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">blt</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">283</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">10</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">bltu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">308</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">11</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">bne</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000015</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">283</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">12</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">jal</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000003</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">47</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">13</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">jalr</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000007</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">107</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">14</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lb</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00002000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">237</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">15</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lbu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00002000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">237</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">16</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lh</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00002000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">249</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">17</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lhu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00002000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">256</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">18</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lui</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">FFFFF800</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000006</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">57</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">19</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">lw</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00002000</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000013</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">259</td>
    </tr>
    <tr style="height:21.2pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">20</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">or</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">11111111</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">480</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">21</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">ori</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00FF00FF</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">197</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">22</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sb</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000001</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">422</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">23</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sh</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00003001</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">475</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">24</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sll</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000400</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">485</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">25</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">slli</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000021</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">233</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">26</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">slt</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000010</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">451</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">27</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">slti</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00FF00FF</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">229</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">28</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sltiu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00FF00FF</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">229</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">29</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sltu</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000010</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000026</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">451</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">30</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sra</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000400</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">504</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">31</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">srai</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000021</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">248</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">32</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">srl</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000400</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000002B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">498</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">33</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">srli</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000021</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000019</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">242</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">34</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sub</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000010</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000025</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">449</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">35</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">sw</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">12233001</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00000017</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">482</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">36</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">xor</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">11111111</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000001B</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">479</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">37</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">xori</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00FF00FF</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">0000000E</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">00C0FFEE</td>
      <td align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle">199</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">&nbsp;</td>
    </tr>
  </tbody>
  <tbody>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <th colspan="5" align="center" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:center;vertical-align:middle;font-size:10.5pt;font-weight:bold;background:#fff">RV32I汇编测试程序执行结果</th>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">1</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">fib1.asm</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top;overflow-wrap:break-word">指令存储器加载： fib1.hex<br>数据存储器0x2000依次加载：0x14,0x20,0x32,0x40</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">执行周期数：</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">130</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">202</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">310</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top">394</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">执行结果，数据存储器地址 M[0x2004中的结果：</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word"><span style="display:inline-block;width:12.47%">&nbsp;</span>&#8203;<span style="display:inline-block;width:20.88%">00001A6D</span>&#8203;<span style="display:inline-block;width:21.61%">00213D05</span>&#8203;<span style="display:inline-block;width:20.51%">EE333961</span>&#8203;<span style="display:inline-block;width:23.00%">61CA20BB</span></td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">如何优化程序？单独处理 n=0 和 n=1，循环末尾用 bge 回跳，省去无条件跳转。</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">2</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">mul1.asm</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top;overflow-wrap:break-word">指令存储器加载： mul1.hex，<br>数据存储器0x2000、0x2004分别依次加载：0x0000007b,0x000001c8;0000ff00,0000ff00</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="2" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">执行周期数：</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">67</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">113</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top">&nbsp;</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">执行结果，寄存器堆x7：</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">第 1 组&nbsp; x7 = 0000DB18&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; 第 2 组&nbsp; x7 = FE010000</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">3</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">divl1.asm</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 3pt;text-align:left;vertical-align:top;overflow-wrap:break-word;letter-spacing:-0.1px">指令存储器加载：div1.hex，<br>数据存储器0x2000、0x2004分别依次加载：0x00000064,0x0000007;0x0000ff00,0x000000fe</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="2" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">执行周期数：</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">65</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">1037</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top">&nbsp;</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">执行结果，寄存器堆x7：x5：</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="5" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle;overflow-wrap:break-word">第 1 组&nbsp; x7 = 0000000E，x5 = 00000002&emsp;&emsp;&emsp; 第 2 组&nbsp; x7 = 00000101，x5 = 00000002</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">4</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">array-add.asm</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top;overflow-wrap:break-word">指令存储器加载：array-add.hex，<br>数据存储器ram0加载 array-add.dat</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td colspan="2" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">执行周期数：</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">87</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:middle">&nbsp;</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top">&nbsp;</td>
    </tr>
    <tr style="height:22.3pt;background:#fff;break-inside:avoid">
      <td align="center" style="border:0.5pt solid #000;padding:0 2pt;white-space:nowrap;word-break:normal;overflow-wrap:normal;text-align:center;vertical-align:middle">&nbsp;</td>
      <td align="left" style="border:0.5pt solid #000;padding:0 3pt;text-align:left;vertical-align:middle">执行结果：</td>
      <td colspan="4" align="left" style="border:0.5pt solid #000;padding:0 5.4pt;text-align:left;vertical-align:top;overflow-wrap:break-word">读取数据存储器0x200开始的10个数据：&nbsp; FFFFFFEE&nbsp; FFFFFFD8&nbsp; FFFFFFA1<br>FFFFFFD0&nbsp; 000000B3&nbsp; 000000B6&nbsp; FFFFFF40&nbsp; 00000065&nbsp; 00000089&nbsp; FFFFFFA2</td>
    </tr>
  </tbody>
</table>
</div>

<div style="page-break-after: always;"></div>

## 思考题

### 1

可以为累加和程序和排序程序分别分配一块存储空间，用来保存各自的数据和运行状态。让 CPU 每完成一定次数的累加运算后，保存当前的 PC 值、寄存器中的数据等，然后切换到排序程序。完成一趟冒泡排序后，再恢复累加和程序的运行状态，继续进行累加。两个程序交替执行，直到全部完成。

### 2

可以采用内存映射的方式，为键盘和 TTY 分别分配不同的地址，通过地址判断电路来选择需要访问的设备。当键盘有按键按下时，将对应的字符编码暂时保存起来，并将输入状态位置为 1。CPU 检测到有数据输入后，通过加载指令读取字符编码，读取完成后将状态位清零。对于 TTY，CPU 可以通过存储指令将需要显示的字符编码写入指定地址，产生相应的写使能信号，使 TTY 显示对应的字符。

### 3

将原来一个时钟周期内完成的指令分成取指、译码、执行、访存和写回几个步骤，每个时钟周期完成一个步骤。增加寄存器保存每一步的执行结果，同时修改控制器，根据指令类型和当前执行的步骤产生对应的控制信号。一条指令执行完毕后，再开始执行下一条指令。

### 4

将单周期 CPU 划分为取指、译码、执行、访存和写回五个阶段，在各阶段之间加入寄存器，保存上一阶段产生的数据和控制信号。每经过一个时钟周期，各条指令进入下一个阶段，同时取出新的指令。

例如，第一条指令执行运算时，第二条指令正在译码，第三条指令正在取指。这样可以提高 CPU 各个部件的利用率。在理想情况下，流水线充满后，每个时钟周期都可以完成一条指令。

<div style="page-break-after: always;"></div>
