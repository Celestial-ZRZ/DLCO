# **实验** 4：存储器及数据通路设计

<span style="font-size:1.3em;"> 241502006 赵睿哲</span>

-----

## 1.只读存储器实验

### 1.1 实验整体方案设计

### 1.1.1 顶层设计模块图

本实验顶层设计即原理图

### 1.1.2 输入输出引脚定义

输入信号：

- Code：输入的ASCII编码

输出信号：

- CodeErr：输⼊合法性检查
- row、LED板：字符数据以及字符显示

### 1.2 实验原理图和电路图

### 1.2.1 实验原理图

首先判断输入的 ASCII 码是否有效，并输出错误标志 CodeErr。随后将合法的 ASCII 码转换为 ROM 中对应的起始地址，各 ROM 的读取地址依次递增 1，从而同时获取字符点阵的 16 行数据，最后将这些数据分别传送至 LED 点阵的对应输入端，实现字符显示。

### 1.2.2 电路图

![1](.\pictures\1.png)

### 1.3 实验数据仿真测试图

![2](.\pictures\2.png)

### 1.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 2.数据存储器实验

### 2.1 实验整体方案设计

### 2.1.1 顶层设计模块图

本实验顶层设计即原理图

### 2.1.2 输入输出引脚定义

输入信号：

- Addr：数据要写入的地址
- Din：写入的数据
- MemOp：写入方式
- CLK：时钟
- CLR：复位信号
- WE：是否为写入

输出信号：

- Dout：当前 Addr 以 MemOp形式读出的值
- AlignErr：当前写入方式是否对齐

### 2.2 实验原理图和电路图

### 2.2.1 实验原理图

首先根据输入的 MemOp 和地址 Addr 的低 2 位生成 4 个 RAM 的片选信号 SEL，并判断地址是否对齐，输出错误标志 AlignErr。写入数据时，根据片选信号计算各 RAM 对应的数据字节位置，通过移位器从 Din 中提取相应的 8 位数据，在 WE 有效且时钟上升沿到来时写入对应 RAM。读取数据时，根据片选信号通过多路选择器选取相应的字节或半字数据，并按照 MemOp 的要求进行零扩展或符号扩展，最后通过多路选择器输出 32 位数据 Dout。

### 2.2.2 电路图

![3](.\pictures\3.png)

### 2.3 实验数据仿真测试图

![4](.\pictures\4.png)

### 2.4 错误现象及分析

完成实验时没有遇到错误

<div style="page-break-after: always;"></div>

## 3.取指令部件实验

### 3.1 实验整体方案设计

### 3.1.1 顶层设计模块图

本实验顶层设计即原理图

### 3.1.2 输入输出引脚定义

输入信号：

- Init Addr：指令执行初始地址
- Imm：立即数寄存器内容
- BusA：rs1 寄存器内容
- CLK：时钟信号
- Reset、NPCASrc、NPCBSrc：控制信号

输出信号：

- PC：当前指令的地址寄存器
- IR：指令存储器的输出内容

### 3.2 实验原理图和电路图

### 3.2.1 实验原理图

首先根据 NPCASrc 和 NPCBSrc 控制两个多路选择器，分别从 PC、BusA 以及常量 4、Imm 中选择操作数，通过加法器计算下一条指令地址。再根据 Reset 信号选择初始地址或计算得到的地址，并在时钟上升沿更新 PC 寄存器。最后取 PC 的第 2～17 位作为 ROM 的地址，读取对应的指令数据并输出 IR。

### 3.2.2 电路图

![5](.\pictures\5.png)

### 3.3 实验数据仿真测试图

![6](.\pictures\6.png)

### 3.4 错误现象及分析

完成实验时没有遇到错误

### 3.5 IFU测试数据表

<table>
  <thead>
    <tr>
      <th rowspan="2">序号</th>
      <th colspan="6">输入</th>
      <th colspan="2">输出（边沿信号有效前）</th>
    </tr>
    <tr>
      <th>Reset</th>
      <th>Initial Address</th>
      <th>Imm</th>
      <th>BusA</th>
      <th>NPCASrc</th>
      <th>NPCBSrc</th>
      <th>PC</th>
      <th>IR</th>
    </tr>
  </thead>
  <tbody>
    <tr><td>1</td><td>1</td><td>0x400</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000000</td><td>ROM[0x0000]</td></tr>
    <tr><td>2</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000400</td><td>ROM[0x0100]</td></tr>
    <tr><td>3</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000404</td><td>ROM[0x0101]</td></tr>
    <tr><td>4</td><td>0</td><td>0</td><td>0x7f8</td><td>0</td><td>0</td><td>1</td><td>0x00000408</td><td>ROM[0x0102]</td></tr>
    <tr><td>5</td><td>0</td><td>0</td><td>0x20c</td><td>0</td><td>0</td><td>1</td><td>0x00000C00</td><td>ROM[0x0300]</td></tr>
    <tr><td>6</td><td>1</td><td>0x1500</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000E0C</td><td>ROM[0x0383]</td></tr>
    <tr><td>7</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00001500</td><td>ROM[0x0540]</td></tr>
    <tr><td>8</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00001504</td><td>ROM[0x0541]</td></tr>
    <tr><td>9</td><td>0</td><td>0</td><td>0</td><td>0x3fbc0</td><td>1</td><td>1</td><td>0x00001508</td><td>ROM[0x0542]</td></tr>
    <tr><td>10</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x0003FBC0</td><td>ROM[0xFEF0]</td></tr>
    <tr><td>11</td><td>0</td><td>0</td><td>0x1fc</td><td>0</td><td>0</td><td>1</td><td>0x0003FBC4</td><td>ROM[0xFEF1]</td></tr>
    <tr><td>12</td><td>0</td><td>0</td><td>0</td><td>0x150c</td><td>1</td><td>1</td><td>0x0003FDC0</td><td>ROM[0xFF70]</td></tr>
    <tr><td>13</td><td>0</td><td>0</td><td>0x0c00</td><td>0</td><td>1</td><td>1</td><td>0x0000150C</td><td>ROM[0x0543]</td></tr>
    <tr><td>14</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000C00</td><td>ROM[0x0300]</td></tr>
    <tr><td>15</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0x00000C04</td><td>ROM[0x0301]</td></tr>
    <tr><td>16</td><td>0</td><td>0</td><td>0xfffff9c8</td><td>0</td><td>0</td><td>1</td><td>0x00000C08</td><td>ROM[0x0302]</td></tr>
    <tr><td>17</td><td>—</td><td>—</td><td>—</td><td>—</td><td>—</td><td>—</td><td>0x000005D0</td><td>ROM[0x0174]</td></tr>
  </tbody>
</table>

<div style="page-break-after: always;"></div>

## 4.取操作数部件IDU实验

### 4.1 实验整体方案设计

### 4.1.1 顶层设计模块图

本实验顶层设计即原理图

### 4.1.2 输入输出引脚定义

输入信号：

- IR：指令
- PC：当前执行的指令的地址
- BusW：待写入 rw 的数据
- RegWr：是否写入 rw
- ExtOp：对指令中的立即数的扩展方式
- CLK：时钟信号
- NPCASrc、NPCBSrc：控制信号

输出信号：

- DataA、DataB：输出数据
- BusA、BusB：rs1、rs2 读出数据
- imm：经过扩展后得到的立即数
- op、funct3、funct7：指令字段

### 4.2 实验原理图和电路图

### 4.2.1 实验原理图

![7](.\pictures\7.png)

### 4.2.2 电路图

![8](.\pictures\8.png)

![9](.\pictures\9.png)

### 4.3 实验数据仿真测试图

![10](.\pictures\10.png)

### 4.4 错误现象及分析

完成实验时没有遇到错误

### 4.5 取操作数部件输入输出数据列表


<table border="1" cellspacing="0" cellpadding="6" style="border-collapse:collapse;text-align:center;">
  <thead>
    <tr>
      <th>PC</th>
      <th>IR</th>
      <th>BusW</th>
      <th>控制信号</th>
      <th>指令功能 / 汇编语句</th>
      <th>DataA、DataB 输出值</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>0</td><td>fedca2b7</td><td>fedca000</td>
      <td>ExtOp=1 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>lui x5, 0xfedca<br>将立即数装入高20位</td>
      <td>DataA=00000000<br>DataB=fedca000</td>
    </tr>
    <tr>
      <td>4</td><td>f9c28293</td><td>fedc9f9c</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>addi x5, x5, -100<br>立即数加法</td>
      <td>DataA=fedca000<br>DataB=ffffff9c</td>
    </tr>
    <tr>
      <td>8</td><td>01006013</td><td>10</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>ori x0, x0, 16<br>按位或运算，x0保持为0</td>
      <td>DataA=00000000<br>DataB=00000010</td>
    </tr>
    <tr>
      <td>c</td><td>06502223</td><td>64</td>
      <td>ExtOp=2 RegWr=0 ALUASrc=0 ALUBSrc=2</td>
      <td>sw x5, 100(x0)<br>按字存储</td>
      <td>DataA=00000000<br>DataB=00000064</td>
    </tr>
    <tr>
      <td>10</td><td>06400303</td><td>ffffff9c</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>lb x6, 100(x0)<br>按字节加载并符号扩展</td>
      <td>DataA=00000000<br>DataB=00000064</td>
    </tr>
    <tr>
      <td>14</td><td>06601423</td><td>68</td>
      <td>ExtOp=2 RegWr=0 ALUASrc=0 ALUBSrc=2</td>
      <td>sh x6, 104(x0)<br>按半字存储</td>
      <td>DataA=00000000<br>DataB=00000068</td>
    </tr>
    <tr>
      <td>18</td><td>06405383</td><td>9f9c</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>lhu x7, 100(x0)<br>按半字加载并零扩展</td>
      <td>DataA=00000000<br>DataB=00000064</td>
    </tr>
    <tr>
      <td>1c</td><td>06701623</td><td>6c</td>
      <td>ExtOp=2 RegWr=0 ALUASrc=0 ALUBSrc=2</td>
      <td>sh x7, 108(x0)<br>按半字存储</td>
      <td>DataA=00000000<br>DataB=0000006c</td>
    </tr>
    <tr>
      <td>20</td><td>4042d413</td><td>ffedc9f9</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=2</td>
      <td>srai x8, x5, 4<br>算术右移4位</td>
      <td>DataA=fedc9f9c<br>DataB=00000404</td>
    </tr>
    <tr>
      <td>24</td><td>006444b3</td><td>123665</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>xor x9, x8, x6<br>按位异或</td>
      <td>DataA=ffedc9f9<br>DataB=ffffff9c</td>
    </tr>
    <tr>
      <td>28</td><td>00649533</td><td>50000000</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>sll x10, x9, x6<br>逻辑左移</td>
      <td>DataA=00123665<br>DataB=ffffff9c</td>
    </tr>
    <tr>
      <td>2c</td><td>008505b3</td><td>4fedc9f9</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>add x11, x10, x8<br>寄存器加法</td>
      <td>DataA=50000000<br>DataB=ffedc9f9</td>
    </tr>
    <tr>
      <td>30</td><td>00b2a633</td><td>1</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>slt x12, x5, x11<br>有符号小于比较</td>
      <td>DataA=fedc9f9c<br>DataB=4fedc9f9</td>
    </tr>
    <tr>
      <td>34</td><td>00b2b6b3</td><td>0</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>sltu x13, x5, x11<br>无符号小于比较</td>
      <td>DataA=fedc9f9c<br>DataB=4fedc9f9</td>
    </tr>
    <tr>
      <td>38</td><td>40b287b3</td><td>aeeed5a3</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=0 ALUBSrc=0</td>
      <td>sub x15, x5, x11<br>寄存器减法</td>
      <td>DataA=fedc9f9c<br>DataB=4fedc9f9</td>
    </tr>
    <tr>
      <td>3c</td><td>06f02823</td><td>70</td>
      <td>ExtOp=2 RegWr=0 ALUASrc=0 ALUBSrc=2</td>
      <td>sw x15, 112(x0)<br>按字存储</td>
      <td>DataA=00000000<br>DataB=00000070</td>
    </tr>
    <tr>
      <td>40</td><td>0067c263</td><td>1</td>
      <td>ExtOp=3 RegWr=0 ALUASrc=0 ALUBSrc=0</td>
      <td>blt x15, x6, 4<br>有符号小于则跳转</td>
      <td>DataA=aeeed5a3<br>DataB=ffffff9c</td>
    </tr>
    <tr>
      <td>44</td><td>0067d263</td><td>1</td>
      <td>ExtOp=3 RegWr=0 ALUASrc=0 ALUBSrc=0</td>
      <td>bge x15, x6, 4<br>有符号大于等于则跳转</td>
      <td>DataA=aeeed5a3<br>DataB=ffffff9c</td>
    </tr>
    <tr>
      <td>48</td><td>0040086f</td><td>4c</td>
      <td>ExtOp=4 RegWr=1 ALUASrc=1 ALUBSrc=1</td>
      <td>jal x16, 4<br>PC相对无条件跳转并保存返回地址</td>
      <td>DataA=00000048<br>DataB=00000004</td>
    </tr>
    <tr>
      <td>4c</td><td>004808e7</td><td>50</td>
      <td>ExtOp=0 RegWr=1 ALUASrc=1 ALUBSrc=1</td>
      <td>jalr x17, 4(x16)<br>寄存器间接跳转并保存返回地址</td>
      <td>DataA=0000004c<br>DataB=00000004</td>
    </tr>
    <tr>
      <td>50</td><td>00001917</td><td>1050</td>
      <td>ExtOp=1 RegWr=1 ALUASrc=1 ALUBSrc=2</td>
      <td>auipc x18, 0x1<br>PC加高位立即数</td>
      <td>DataA=00000050<br>DataB=00001000</td>
    </tr>
  </tbody>
</table>

<div style="page-break-after: always;"></div>

## 5.数据通路实验

### 5.1 实验整体方案设计

### 5.1.1 顶层设计模块图

先设计跳转控制器子电路，再修改取指令子电路，最后把 IFU 取指令部件子电路、指令存储器、Banc 子电路、IDU 子电路、ALU 子电路和 DataRAM 子电路连接起来即可。

### 5.1.2 子模块描述

跳转控制器 BandJ ⽤于决定 NPCASrc 和 NPCBSrc

![11](.\pictures\11.png)

### 5.1.3 输入输出引脚定义

输入信号：

- Init Addr：指令执行初始地址
- ExtOp：对指令中的立即数的扩展方式
- RegWr：是否写入 rw
- MemOp：写入方式
- MemtoReg：控制内存读写还是寄存器读写
- CLK：时钟信号
- Reset：复位
- ALUASrc、ALUBSrc：控制信号
- ALUctr：控制 ALU 操作模式
- BandJ：控制跳转模式

输出信号：

- PC：当前指令的地址寄存器
- Din：写入的数据
- BusW：待写入 rw 的数据
- NPCASrc、NPCBSrc：控制信号

### 5.2 实验原理图和电路图

### 5.2.1 实验原理图

![12](.\pictures\12.png)

### 5.2.2 电路图

![13](.\pictures\13.png)

![14](.\pictures\14.png)

### 5.3 实验数据仿真测试图

![15](.\pictures\15.png)

### 5.4 错误现象及分析

完成实验时没有遇到错误

### 5.5 21 条 RV32I 指令代码及控制信号赋值

<table border="1" cellspacing="0" cellpadding="6" style="border-collapse:collapse;text-align:center;">
  <thead>
    <tr>
      <th rowspan="2">序号</th>
      <th rowspan="2">指令</th>
      <th rowspan="2">控制信号赋值（未列出的控制信号为 0）</th>
      <th colspan="5">输出信号值</th>
    </tr>
    <tr>
      <th>PC</th>
      <th>BusW</th>
      <th>Din</th>
      <th>NPCASrc</th>
      <th>NPCBSrc</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>1</td><td>fedca2b7</td>
      <td>ExtOp=1, RegWr=1, ALUBSrc=2, ALUctr=f</td>
      <td>00000400</td><td>fedca000</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>2</td><td>f9c28293</td>
      <td>RegWr=1, ALUBSrc=2</td>
      <td>00000404</td><td>fedc9f9c</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>3</td><td>01006013</td>
      <td>RegWr=1, ALUBSrc=2, ALUctr=6</td>
      <td>00000408</td><td>00000010</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>4</td><td>06502223</td>
      <td>ExtOp=2, MemWr=1, ALUBSrc=2</td>
      <td>0000040c</td><td>00000064</td><td>fedc9f9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>5</td><td>06400303</td>
      <td>MemOp=5, RegWr=1, ALUBSrc=2, MemtoReg=1</td>
      <td>00000410</td><td>ffffff9c</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>6</td><td>06601423</td>
      <td>ExtOp=2, MemWr=1, MemOp=6, ALUBSrc=2</td>
      <td>00000414</td><td>00000068</td><td>ffffff9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>7</td><td>06405383</td>
      <td>MemOp=2, RegWr=1, ALUBSrc=2, MemtoReg=1</td>
      <td>00000418</td><td>00009f9c</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>8</td><td>06701623</td>
      <td>ExtOp=2, MemWr=1, MemOp=6, ALUBSrc=2</td>
      <td>0000041c</td><td>0000006c</td><td>00009f9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>9</td><td>4042d413</td>
      <td>RegWr=1, ALUBSrc=2, ALUctr=d</td>
      <td>00000420</td><td>ffedc9f9</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>10</td><td>006444b3</td>
      <td>RegWr=1, ALUctr=4</td>
      <td>00000424</td><td>00123665</td><td>ffffff9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>11</td><td>00649533</td>
      <td>RegWr=1, ALUctr=1</td>
      <td>00000428</td><td>50000000</td><td>ffffff9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>12</td><td>008505b3</td>
      <td>RegWr=1</td>
      <td>0000042c</td><td>4fedc9f9</td><td>ffedc9f9</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>13</td><td>00b2a633</td>
      <td>RegWr=1, ALUctr=2</td>
      <td>00000430</td><td>00000001</td><td>4fedc9f9</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>14</td><td>00b2b6b3</td>
      <td>RegWr=1, ALUctr=3</td>
      <td>00000434</td><td>00000000</td><td>4fedc9f9</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>15</td><td>40b287b3</td>
      <td>RegWr=1, ALUctr=8</td>
      <td>00000438</td><td>aeeed5a3</td><td>4fedc9f9</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>16</td><td>06f02823</td>
      <td>ExtOp=2, MemWr=1, ALUBSrc=2</td>
      <td>0000043c</td><td>00000070</td><td>aeeed5a3</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>17</td><td>0067c263</td>
      <td>ExtOp=3, ALUctr=2, BandJ=6</td>
      <td>00000440</td><td>00000001</td><td>ffffff9c</td><td>0</td><td>1</td>
    </tr>
    <tr>
      <td>18</td><td>0067d263</td>
      <td>ExtOp=3, ALUctr=2, BandJ=7</td>
      <td>00000444</td><td>00000001</td><td>ffffff9c</td><td>0</td><td>0</td>
    </tr>
    <tr>
      <td>19</td><td>0040086f</td>
      <td>ExtOp=4, RegWr=1, ALUASrc=1, ALUBSrc=1, BandJ=1</td>
      <td>00000448</td><td>0000044c</td><td>00000000</td><td>0</td><td>1</td>
    </tr>
    <tr>
      <td>20</td><td>004808e7</td>
      <td>RegWr=1, ALUASrc=1, ALUBSrc=1, BandJ=2</td>
      <td>0000044c</td><td>00000450</td><td>00000000</td><td>1</td><td>1</td>
    </tr>
    <tr>
      <td>21</td><td>00001917</td>
      <td>ExtOp=1, RegWr=1, ALUASrc=1, ALUBSrc=2</td>
      <td>00000450</td><td>00001450</td><td>00000000</td><td>0</td><td>0</td>
    </tr>
  </tbody>
</table>

<div style="page-break-after: always;"></div>

## 思考题

### 1

![16](.\pictures\16.png)

![17](.\pictures\17.png)

![18](.\pictures\18.png)

将“NJUCS”对应的显示数据提取出来并复制一份，作为实验 5.1 中各 ROM 的存储内容。这样每当地址增加 1 时，LED 点阵的每一行就会显示原本下一行的数据，从而实现显示内容的移动。因此，可以利用时钟信号驱动计数器，使地址不断递增并循环，实现字符的滚动显示。

### 2

如果 PC 寄存器、寄存器堆和数据存储器的写入时钟触发边沿不一致，可能导致各部件的数据更新不同步，使 CPU 读取的指令不是当前周期应执行的指令，或者读取到尚未更新的数据，进而造成指令执行错误，严重时可能引发程序异常。

### 3

可以在程序结束时使 RESET 保持为 1，使 PC 在每个有效时钟沿重新加载初始地址，但这种方式属于持续复位，并非真正停机。也可以在程序末尾使用 `jal x0, 0` 指令，使 CPU 始终跳转到当前地址，不再执行后续指令。若需要真正停止运行，可以增加 HALT 控制信号，在检测到停机条件后禁止 PC 更新以及寄存器堆和数据存储器写入，从而停止程序执行。

<div style="page-break-after: always;"></div>

## 实验五线下验收表（2026）

| 序号 | 指令（PC=0） | 控制信号赋值（未列出的控制信号值为 0）          | 指令解析                     | 输出信号值           |
| :--: | :----------: | :---------------------------------------------- | :--------------------------- | :------------------- |
|  1   |   008000ef   | ExtOp=4，RegWr=1，ALUASrc=1，ALUBSrc=1，BandJ=1 | Imm=0x00000008               | NPCASrc=0，NPCBSrc=1 |
|  2   |   ffdff06f   | ExtOp=4，RegWr=1，ALUASrc=1，ALUBSrc=1，BandJ=1 | Imm=0xFFFFFFFC               | NPCASrc=0，NPCBSrc=1 |
|  3   |   00100013   | RegWr=1，ALUBSrc=2                              | 汇编语句：`addi x0, x0, 0x1` | BusW=0x00000001      |
|  4   |   deadc2b7   | ExtOp=1，RegWr=1，ALUBSrc=2，ALUctr=15          | Imm=0xDEADC000               | BusW=0xDEADC000      |
|  5   |   eef28293   | RegWr=1，ALUBSrc=2                              | Imm=0xFFFFFEEF               | BusW=0xDEADBEEF      |
|  6   |   00c10337   | ExtOp=1，RegWr=1，ALUBSrc=2，ALUctr=15          | 汇编语句：`lui x6, 0x00C10`  | BusW=0x00C10000      |
|  7   |   fee30313   | RegWr=1，ALUBSrc=2                              | Imm=0xFFFFFFEE               | BusW=0x00C0FFEE      |
|  8   |   0062be33   | RegWr=1，ALUctr=3                               | 汇编语句：`sltu x28, x5, x6` | BusW=0x00000000      |
|  9   |   0062aeb3   | RegWr=1，ALUctr=2                               | Rs1=5，rs2=6                 | BusW=0x00000001      |
|  10  |   01000513   | RegWr=1，ALUBSrc=2                              | Imm=0x00000010               | BusW=0x00000010      |
|  11  |   00552023   | ExtOp=2，MemWr=1，ALUBSrc=2                     | Imm=0x00000000               | Din=0xDEADBEEF       |
|  12  |   00652223   | ExtOp=2，MemWr=1，ALUBSrc=2                     | 汇编语句：`sw x6, 0x4(x10)`  | Din=0x00C0FFEE       |
|  13  |   00452f03   | RegWr=1，ALUBSrc=2，MemtoReg=1                  | 汇编语句：`lw x30, 0x4(x10)` | BusW=0x00C0FFEE      |
|  14  |   00550f83   | RegWr=1，ALUBSrc=2，MemOp=5，MemtoReg=1         | 汇编语句：`lb x31, 0x5(x10)` | BusW=0xFFFFFFFF      |
|  15  |   00654583   | RegWr=1，ALUBSrc=2，MemOp=1，MemtoReg=1         | Rd=11                        | BusW=0x000000C0      |
|  16  |   01f2f633   | RegWr=1，ALUctr=7                               | Rd=12                        | BusW=0xDEADBEEF      |
|  17  |   4102d693   | RegWr=1，ALUBSrc=2，ALUctr=13                   | Imm=0x00000410               | BusW=0xFFFFDEAD      |
|  18  |   01031713   | RegWr=1，ALUBSrc=2，ALUctr=1                    | Imm=0x00000010               | BusW=0xFFEE0000      |
|  19  |   fdde00e3   | ExtOp=3，ALUctr=2，BandJ=4                      | Imm=0xFFFFFFC0               | NPCASrc=0，NPCBSrc=0 |
|  20  |   00000073   |                                                 | 汇编语句：`ecall`            |                      |
