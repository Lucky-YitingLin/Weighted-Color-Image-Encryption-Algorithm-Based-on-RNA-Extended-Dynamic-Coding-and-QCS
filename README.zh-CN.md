# CIEA-RQ：基于 RNA 扩展动态编码与量子混沌系统的加权彩色图像加密

[English](README.md) | [论文原文](docs/paper/ciea-rq-paper.pdf)

本仓库提供论文 **《Weighted Color Image Encryption Algorithm Based on RNA Extended Dynamic Coding and Quantum Chaotic System》** 所述 CIEA-RQ 加权彩色图像加密算法的 MATLAB 实现，并对原始实验代码进行了结构化整理、注释补全与可复现实验适配。

> Zhang, X. et al. *Weighted Color Image Encryption Algorithm Based on RNA Extended Dynamic Coding and Quantum Chaotic System*. **Entropy** 2025, 27, 852. [https://doi.org/10.3390/e27080852](https://doi.org/10.3390/e27080852)

算法按信息权重分离像素的高四位和低四位：高四位依次执行三维分块置乱、三轴旋转、比特反转、RNA 扩展动态编码及扩散；低四位执行轻量级 XOR；最后将两路结果做交叉迭代扩散，合成为密文图像。

> **科研软件说明。** 本项目用于论文复现与研究，不是经过安全审计的密码学库。请勿单独将其用于生产环境、受监管数据或安全关键数据的保护；密钥必须通过独立且安全的机制传输和保存。

## 特性

- 实现论文中的 384 种互补 RNA 扩展编码规则及三张 RNA 运算表。
- 使用明文图像的 SHA-256 摘要派生八组量子 Logistic 映射参数。
- 提供清晰的加密/解密 API、端到端演示和确定性往返测试。
- 在运行前校验图像类型、通道数、尺寸和密钥格式。
- 将源代码、文档、示例数据、测试和论文分别组织，便于阅读与复现。

## 环境要求

- MATLAB R2022b 或更高版本。
- 核心算法不依赖第三方 MATLAB 工具箱；演示脚本仅使用 MATLAB 标准图像读写与显示功能。
- 输入必须为 `uint8`、三通道 RGB 图像，且图像高与宽均能被 4 整除。

## 快速开始

在仓库根目录启动 MATLAB 后运行：

```matlab
addpath(genpath("src"));
run("examples/run_demo.m");
```

演示脚本会加密 `examples/input/4.2.07.tiff`，将密文写入 `examples/output/`，再使用返回的密钥解密并验证是否无损恢复。输出目录已被 Git 忽略。

在自己的脚本中调用：

```matlab
addpath(genpath("src"));

plaintext = imread("path/to/rgb-image.png");
[ciphertext, keyHex] = ciearq_encrypt(plaintext);

% 请通过独立、安全的通道传输并保存 keyHex。
recovered = ciearq_decrypt(ciphertext, keyHex);
assert(isequal(plaintext, recovered));
```

`keyHex` 是用于派生混沌映射参数的 64 字符 SHA-256 十六进制摘要。加密函数会显式返回它，因为接收端无法仅根据密文重建与明文相关的密钥。

## 目录结构

```text
.
├── src/                    # 公开 API 与 CIEA-RQ 算法实现
├── examples/
│   ├── input/              # 一张与论文实验关联的 RGB 示例图像
│   └── run_demo.m          # 加密与解密的端到端演示
├── tests/
│   └── test_round_trip.m   # 确定性功能测试
├── docs/
│   └── paper/              # 仓库随附的论文原文
├── README.md               # 英文说明
├── README.zh-CN.md         # 中文说明
└── LICENSE                 # Apache License 2.0
```

## API

| 函数 | 说明 |
| --- | --- |
| `ciearq_encrypt(plaintext)` | 加密合法的 RGB `uint8` 图像，并返回 `[ciphertext, keyHex]`。 |
| `ciearq_decrypt(ciphertext, keyHex)` | 使用匹配密钥从密文恢复明文。 |
| `ciearq_key_from_image(image)` | 返回论文中由图像派生的 SHA-256 密钥材料。 |

公开函数位于 `src/`，同目录其余函数均为实现辅助模块。各函数文件顶部均提供输入、输出、尺寸要求和处理说明。

## 算法流程

1. 对明文像素字节做 SHA-256 哈希，并派生八组量子 Logistic 映射参数。
2. 将每个 RGB 通道拆分为高四位与低四位比特平面。
3. 对高位平面执行 `4 x 4 x 4` 分块置换、三轴旋转、比特反转与 RNA 扩展动态编码/扩散。
4. 使用混沌序列对低四位半字节做 XOR。
5. 对高低两路半字节流模 16 交叉迭代扩散，再合成为 RGB 密文。
6. 解密时按相反顺序执行所有精确逆操作。

高、低半字节重组时采用 `16` 作为权重，符合 8 位像素的十六进制组合方式。

## 从旧目录迁移

原 `RNA...` 历史目录、单体脚本、重复辅助函数及批量实验图像已从当前项目结构中移除。请使用以下维护中的替代入口：

| 旧资源 | 当前替代项 |
| --- | --- |
| `main.m` / `only_encryption.m` / `only_decryption.m` | `examples/run_demo.m` |
| `encryption.m` | `ciearq_encrypt.m` |
| `decryption.m` | `ciearq_decrypt.m` |
| `hash.m` 与 `char2dec.m` | `ciearq_key_from_image.m` 与 `ciearq_parameters.m` |

新 API 会显式返回密钥并校验输入，避免旧版解密演示依赖本地存在的明文图像。

## 验证

运行确定性功能测试：

```matlab
addpath(genpath("src"));
run("tests/test_round_trip.m");
```

测试会检查小型合成 RGB 图像是否能够精确恢复、同一输入是否生成确定性密文，以及非法图像尺寸和非法密钥是否被正确拒绝。

## 限制与复现说明

- 为匹配算法中 `4 x 4 x 4` 的高位平面分块，当前实现仅接受高和宽可被 4 整除的 `uint8` RGB 图像。
- 不同 MATLAB 版本或硬件的浮点混沌轨迹可能存在差异。复现实验时请同时保存 MATLAB 版本和密钥材料。
- 原仓库包含大量研究图像与历史密文输出，它们并非运行时依赖。为降低克隆体积，本次整理仅保留一张与论文实验关联的示例输入图像。
- 本代码实现的是论文方法，任何实际部署前均应独立评估其安全性。

## 引用

若在研究中使用本项目，请引用论文：

```bibtex
@article{zhang2025ciearq,
  author  = {Zhang, Xiangyu and Wen, Heping and Feng, Wei and Kang, Shenghao and Xie, Zhiyu and Zhang, Xuexi and Lin, Yiting},
  title   = {Weighted Color Image Encryption Algorithm Based on RNA Extended Dynamic Coding and Quantum Chaotic System},
  journal = {Entropy},
  volume  = {27},
  number  = {8},
  pages   = {852},
  year    = {2025},
  doi     = {10.3390/e27080852}
}
```

## 许可证

本项目采用 [Apache License 2.0](LICENSE)。

## 版本说明

本开源代码受人员变动、实验室搬迁、设备损坏等多种因素影响，代码版本可能存在细微差异，代码可能为早期 Demo 版本或迭代修复过程中的中间版本，但项目对应的核心思想与实现方法保持一致。
