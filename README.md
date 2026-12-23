# 推点着色的逐点界与总量界

**[阅读中文短文（PDF，3 页）](./bmo-pushing.pdf)** · [排版源文件（Typst）](./main.typ) · [BMO 原论文，第 5 页](https://dmtcs.episciences.org/articles/14963/download#page=5)

这份研究稿给出 Bensmail–Marcille–Orenga 推点猜想 2.6 的证明，并讨论同一方案的逐点界、总推数界和逐边禁差推广。适用对象是所有没有 $K_2$ 连通分量的有限简单图，不要求连通或正则。

## 问题与结论

初始时每条边的权重都是 1。推动顶点一次，就给与它相接的每条边加 1。目标是让每条边两端的关联边权和不同。BMO 猜想要求：存在一种方案，使任何顶点的推数都不超过图的最大度，即 $P^l(G)\leq\Delta(G)$。

令 $U$ 为原图中度至少为 2 的顶点集，令 $H=G[U]$。这里只筛选一次，不反复删除叶点。短文证明存在一个合法方案，在 $U$ 外不推动任何顶点，并且同时满足

$$
0\leq \rho(v)\leq d_H(v)\quad(v\in U),\qquad
\sum_{v\in V(G)}\rho(v)\leq |E(H)|.
$$

当 $G=K_n$ 且 $n\geq 3$ 时，任意两个顶点的推数必须不同。用 $0,1,\ldots,n-1$ 恰好同时达到最大推数和总推数的界。

## 两种证明与来源

- **第 3 节：非零单项式。** 采用 [Anthropic 研究笔记 000214 的计数判据（b）](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000214-list-1-2-3-conjecture/tex/forms.tex)，用单项式的实际指数限制每个顶点的可选推数。指数之和恰为内部边数。这条证明不依赖第 4 节。另见 [Wu–Yang 的加权积和式结果](https://arxiv.org/abs/2612.29378)。
- **第 4 节：关联矩阵。** 将 Zixuan He 公开摘要中的无符号关联矩阵与 Fischer 内积方法用于内部顶点，保留所有原图边列。第 5 节的逐边禁差推广使用第 3 节的计数判据。

## 先行工作与稿件状态

Zixuan He 在 2026 年 12 月 10 日登记的 [预印本摘要（DataCite）](https://api.datacite.org/dois/10.5281/zenodo.25065321) 已陈述一般图上的逐点度数界及证明思路。[Zenodo 版本记录](https://zenodo.org/records/25065322) 后被移除。本文据可查的摘要说明来源，未核阅该预印本全文，**不主张首次证明**。另见 [Rautenbach、Schwartze 与 Werner 对特殊图类的研究](https://doi.org/10.61091/ars167-10)。

本稿在 AI 辅助下推导、核对和撰写，未经同行评审。欢迎通过 Issues 指出证明中的问题，或补充更早的文献。

## 本地排版

安装 Typst 和 Noto Serif CJK SC、Noto Sans CJK SC 字体。在本目录运行以下命令，生成单独的预览文件：

```sh
typst compile main.typ preview.pdf
```
