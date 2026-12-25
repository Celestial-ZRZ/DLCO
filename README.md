# README

## 目录结构

```text
DLCO/
├── lab1/                    # 基本逻辑部件设计（6 个电路文件）
├── lab2/                    # 组合逻辑部件设计（5 个电路文件）
├── lab3/                    # 同步时序部件设计（5 个电路文件）
├── lab4/                    # 运算部件设计
│   ├── lab4.*.circ          # 加法器、桶形移位器与 ALU
│   ├── lab4实验报告.md
│   └── pictures/            # 实验截图
├── lab5/                    # 存储器及数据通路
│   ├── lab5.*.circ          # 存储器、取指、译码与数据通路
│   ├── *.hex                # 存储器初始化与测试数据
│   ├── lab5实验报告.md
│   └── pictures/            # 实验截图
├── lab6/                    # 单周期 CPU 设计与测试
│   ├── lab6.*.circ          # 控制器与单周期 CPU
│   ├── *.asm                # RISC-V 汇编测试程序
│   ├── *.hex                # 测试程序的机器码
│   ├── lab6实验报告.md
│   ├── pictures/            # 实验截图
│   └── 线下验收/            # lab6.5.circ、RV32I 和 C 程序测试
├── lab8/                    # 流水线 CPU 设计与测试
│   ├── lab8.*.circ          # 流水线 CPU 与冒险处理
│   ├── *.asm                # RISC-V 汇编测试程序
│   ├── *.hex                # 测试程序的机器码
│   ├── lab8实验报告.md
│   ├── pictures/            # 实验截图
│   ├── C Test - offline/    # 冒泡排序与快速排序测试
│   └── testcase/            # RV32I 指令测试用例
├── .gitignore
└── README.md
```

## 致谢

本实验参考了<https://github.com/RiceCakeInJar/DLCO>和<https://github.com/IAmDannyCN/NJU_DLCO>，以及同班大佬hyf共享在南大信计强基box中的实现，有相当一部分电路的实现是直接CV过来的

同时感谢飞速发展的AI，给了笔者偷懒的可能（~~直接把.circ和实验文档丢给AI就可以去刷视频了~~），但是还是建议至少要把电路结构搞懂（毕竟需要线下验收），复杂的连线个人认为也确实没有人工的必要。

