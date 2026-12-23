#set document(title: "推点着色的逐点界与总量界", description: "Bensmail–Marcille–Orenga 猜想 2.6 的两个证明与逐边禁差推广")
#let ink = rgb("#172a3b")
#let blue = rgb("#116665")
#let quiet = rgb("#496175")
#let rule = rgb("#b8cbc9")
#let sans = ("Noto Sans CJK SC", "Libertinus Serif")
#let bodyface = ("Libertinus Serif", "Noto Serif CJK SC")
#let lab(it) = text(font: sans, fill: blue, weight: "bold", it)
#let bar() = line(length: 100%, stroke: 0.5pt + rule)
#set page(paper: "a4", margin: (x: 22mm, top: 23mm, bottom: 22mm),
  header: context [#set text(font: sans, size: 9pt, fill: quiet)
    #lab[图论研究短文] #h(6pt) / #h(6pt) 顶点推送与局部不规则性 #h(1fr) BMO #h(4pt) · #h(4pt) 猜想 2.6
    #v(-3pt)#bar()],
  footer: context [#set text(font: sans, size: 9pt, fill: quiet)
    #bar()#v(-2pt)研究稿 #h(6pt) · #h(6pt) 2026 年 12 月 23 日 #h(1fr) #counter(page).display("1 / 1", both: true)])
#set text(font: bodyface, lang: "zh", region: "CN", size: 11.6pt, fill: ink)
#set par(justify: true, leading: 0.80em, spacing: 1.02em)
#set math.equation(numbering: none)
#show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
#let sec(n, name) = block(above: 14pt, below: 8pt)[#set text(font: sans, size: 14pt, weight: "bold");#text(fill: blue)[#n]#h(9pt)#name]
#let kw(x) = text(font: sans, weight: "bold", fill: ink, x)
#let boxthm(it) = block(width: 100%, fill: rgb("#f0f6f5"), stroke: (left: 2.1pt + blue), inset: (x: 12pt, y: 10pt), above: 10pt, below: 10pt, it)
#let endproof = box(stroke: 0.65pt + blue, width: 7.1pt, height: 7.1pt)
#let refno(n) = text(fill: blue, size: 9.3pt)[\[#n\]]
#let ur(url, it) = link(url, text(fill: blue, it))
#let loc = $P^l$
#let glo = $P^t$
#align(center)[
  #text(size: 22pt, font: sans, weight: "bold")[推点着色的逐点界与总量界]
  #v(1pt)
  #text(size: 12pt, fill: quiet)[Bensmail–Marcille–Orenga 猜想 2.6 的两个证明与逐边禁差推广]
]
#v(3pt)
#block(inset: (x: 6pt))[
  #set text(size: 10.5pt)
  #lab[摘要] #h(4pt) 对没有 $K_2$ 连通分量的有限简单图，我们给出一种推点方案，使相邻顶点的关联边权和不同。只需推动原图中度至少为 2 的顶点，且每个顶点的推数不超过它在这些顶点所诱导子图中的度，总推数不超过该子图的边数。完全图同时达到这两个上界。证明的关键是用非零单项式的实际指数控制总推数。本文还给出逐边指定禁差集合的推广。
]
#sec[1][问题与记号]
设 $G=(V,E)$ 是有限无向简单图，$n=|V|$。每条边初始权为 1。推动一次顶点 $v$，就把与 $v$ 关联的每条边的权增加 1。给定各点的推数 $rho: V arrow.r NN_0$，边权和顶点得分为
$ w_rho (u v) = 1+rho(u)+rho(v), quad sigma_rho (v) = d_G (v)(1+rho(v)) + sum_(u in N_G (v)) rho(u). $
若每条边 $u v$ 都满足 $sigma_rho (u) != sigma_rho (v)$，则称 $rho$ 为合法推点方案。若某个连通分量恰为 $K_2$，其两端得分恒等，故必须排除这种分量。允许孤立点和非连通图。

沿用 Bensmail、Marcille 和 Orenga（BMO）#refno(1) 的记号，以合法方案为取值范围，定义
$ P^l (G) = min_rho max_(v in V) rho(v), quad P^t (G) = min_rho sum_(v in V) rho(v). $
上标 $l$ 表示局部，$t$ 表示总量。BMO 在原文第 5 页的猜想 2.6 中提出 $P^l (G) <= Delta(G)$。本文不要求两个最小值由同一方案取得。
#sec[2][同一方案的两个界]
记 $U = {v in V : d_G (v) >= 2}$，$H = G[U]$，$m_H = |E(H)|$。这里按原图的度只筛选一次，并不反复删除叶点。无边图可直接取全零方案；空图的最大度和最大推数约定为 0。
#boxthm[
  #kw[定理 1] #h(4pt) 若 $G$ 没有 $K_2$ 连通分量，则存在合法方案 $rho$，在 $V without U$ 上恒为 0，且
  $ 0 <= rho(v) <= d_H (v) quad (v in U), quad sum_(v in V) rho(v) <= m_H. $
  因此 $P^l (G) <= Delta(H) <= Delta(G)$，且 $P^t (G) <= m_H <= |E| <= (n Delta(G)) / 2$。
]
#kw[界的紧性。] 对 $G=K_n$、$n>=3$，有 $H=G$ 且
$ sigma_rho (u)-sigma_rho (v)=(n-2)(rho(u)-rho(v)). $
故推数必须两两不同，取 $0,1,dots,n-1$ 即可。这给出 $P^l (K_n)=n-1$ 和 $P^t (K_n)=(n(n-1))/2$，与 BMO 的观察 3.2 及其后讨论一致。

#kw[相关工作。] BMO 的定理 2.4 给出了 $Delta(G)^2$ 上界。文献 #refno(2) 证明了三正则图和正则二分图的情形。He 的预印本摘要 #refno(5) 已提出一般图上逐点不超过原图度数的结论。本文不主张首证；第 3 节用计数判据证明定理 1，第 4 节则给出不依赖该判据的证明。
#pagebreak()
#sec[3][非零单项式与定理 1 的证明]
#kw[引理 2（线性形式的计数判据）。] 设 $L_j$ 是实线性形式，每个至少含两个变量。给定整数 $t_j>=1$ 和 $c_i>=0$。以 $N(J)$ 记在某个 $L_j$（$j in J$）中系数非零的变量指标的集合。若对每个非空 $J$ 都有
$ sum_(i in N(J)) c_i >= sum_(j in J) (t_j+1). #h(28pt) "(1)" $
则 $product_j L_j^(t_j)$ 有一个系数非零的单项式 $x^a$ 满足各 $a_i<=c_i$。这是文献 #refno(3) 中一般计数判据的推论 (b) 所给的情形；$t_j=1$ 时也可由 #refno(4) 的非零积和式定理得到。

#kw[引理 3（缩小取值范围）。] 若实多项式 $Q$ 的总次数为 $m$，且 $x^a$ 的系数非零，其中 $sum_i a_i=m$，则存在整数点 $0<=x_i<=a_i$ 使 $Q(x)!=0$。

#kw[证明。] 令 $D_i$ 为第 $i$ 个坐标上的单位前向差分。对总次数不超过 $m$ 的单项式，若其指数向量不等于 $a$，就必有某个指数小于 $a_i$，因此被相应的差分消去。记 $[x^a] Q$ 为 $Q$ 中 $x^a$ 的系数。于是
$ ((product_i D_i^(a_i)) Q)(0) = (product_i a_i !) [x^a] Q != 0. $
左侧只用到所述整数网格上的函数值。若网格上处处为零，左侧也应为零，矛盾。#h(1fr)#endproof

#kw[定理 1 的证明。] 令 $rho(v)=x_v$（$v in U$），其余顶点取 0。给每条内部边 $e=u v in E(H)$ 任取一个端点次序，写成
$ sigma_rho (u)-sigma_rho (v)=d_G (u)-d_G (v)+L_e (x). $
线性部分 $L_e$ 中，$x_u$ 的系数为 $d_G (u)-1$，$x_v$ 的系数为 $1-d_G (v)$。二者都非零，因为两端在原图中的度至少为 2。令 $c_v=d_H (v)$。对任意非空内部边集 $J$，以 $V(J)$ 表示其端点集。由 $V(J) subset.eq N(J)$ 及每条边贡献两次端点度数，得
$ sum_(v in N(J)) c_v >= sum_(v in V(J)) d_H (v) >= 2 |J|. #h(28pt) "(2)" $
在引理 2 中取 $t_e=1$。因此 $product_(e in E(H)) L_e (x)$ 含有系数非零的 $x^a$，满足 $a_v<=d_H (v)$。该乘积正是下列多项式的最高次齐次部分：
$ Q(x) = product_(e=u v in E(H)) (sigma_rho (u)-sigma_rho (v)). $
故 $sum_(v in U) a_v=m_H$。由引理 3 可选 $x_v in {0,dots,a_v}$ 使 $Q(x)!=0$。这同时给出逐点界和总量界，且所有内部边均已区分。若 $E(H)$ 为空，空积为 1，直接取全零方案。

剩余每条边都有一个叶端 $z$，其邻点 $u$ 的度至少为 2。$z$ 的得分等于这条边的权，$u$ 的得分还包括至少一条其他边的正权，故 $sigma_rho (u)>sigma_rho (z)$。孤立点没有约束。#h(1fr)#endproof

#kw[推论（最大平均度界）。] 若 $U$ 非空，令 $k=ceil("mad"(H))$，其中
$ "mad"(H) = max_(emptyset != S subset.eq U) (2 |E(H[S])|)/(|S|). $
将式 (2) 中的容量改为统一的 $k$，则 $k |N(J)|>=k |V(J)|>=2 |J|$。故另有 $P^l (G)<=ceil("mad"(H))$。这里不主张这一方案仍满足定理 1 的逐点界。
#pagebreak()
#sec[4][定理 1 的另一证明：关联矩阵]
下面把 He 公开摘要 #refno(5) 中的内积方法限制到内部顶点。这一证明不依赖引理 2。令 $R$ 为 $G$ 的无符号点边关联矩阵中以 $U$ 为行的子矩阵，#kw[保留原图的全部边列]。置 $M=R R^⊤$，$b=(d_G (v))_(v in U)$。则内部得分向量为 $b+M x$。记
$ F(y)=product_(u v in E(H))(y_u-y_v), quad ⟨f,g⟩_F = sum_a a! [x^a] f dot [x^a] g, $
其中 $a! = product_i a_i !$。这是实多项式的 Fischer 内积。对实矩阵 $A$，代入 $A$ 与代入 $A^⊤$ 互为伴随：
$ ⟨f ∘ A,g⟩_F=⟨f,g ∘ A^⊤⟩_F. $
事实上，内积可写成 $f(∂)g$ 在原点的值，直接对单项式求导即可验证。故左侧等于 $f(A ∂_z)g(z)$ 在 $z=0$ 处的值，右侧由链式法则给出同一表达式。取 $A=R$、$f=F$、$g=F ∘ R$，得
$ ⟨F,F ∘ M⟩_F = ⟨F ∘ R,F ∘ R⟩_F > 0. $
严格正性来自 $F(R z)!=0$（作为多项式）：每条内部边 $u v$ 的变量在两端相消，但 $u$ 的另一条关联边不与 $v$ 关联，故对应因子非零。于是 $F$ 与 $F ∘ M$ 至少共享一个系数均非零的单项式。其指数满足 $a_v<=d_H (v)$，因为 $F$ 的每个因子只用两个端点之一，且 $sum_v a_v=m_H$。对 $F(b+M x)$ 应用引理 3，再如前处理叶边，即得定理 1。#h(1fr)#endproof
#sec[5][逐边禁差推广]
#kw[定理 4。] 为每条内部边 $e=u v$ 固定端点次序，指定非空有限禁差集 $B_e subset.eq RR$，令 $t_e=|B_e|$。可令 $U$ 外的推数为零，并在 $U$ 上选非负整数推数，使
$ sigma_rho (u)-sigma_rho (v) in.not B_e, quad rho(v) <= ceil(1/2 sum_(e in E(H): v in e)(t_e+1)), quad sum_(v in U) rho(v) <= sum_(e in E(H)) t_e. $
若所有 $B_e$ 都含 0，则这也是合法推点方案。叶边仅要求两端得分不同。

#kw[证明。] 以逐点上界为 $c_v$。对任意 $J$，每条 $e in J$ 在两个端点各贡献 $(t_e+1)/2$，故式 (1) 成立。对所有 $e=u v$、$r in B_e$ 的因子 $sigma_rho (u)-sigma_rho (v)-r$ 作乘积，最高次部分为 $product_e L_e^(t_e)$。依次应用引理 2、3 即得。#h(1fr)#endproof

#kw[逐点系数的紧性。] 若每条内部边有 $2k-1$ 个禁差（$k>=1$），逐点上界化为 $k d_H (v)$。在 $K_n$（$n>=3$）上，为每条边取禁差集
$ B_e = {(n-2) j : j in ZZ, |j| < k}. $
由第 2 节的差值公式，任意两点的推数至少相差 $k$。最大推数至少为 $k(n-1)$，取 $0,k,dots,(n-1)k$ 即可达到。因此这里的系数 $k$ 不能统一减小。
#sec[6][参考文献与先行记录]
#set text(size: 9.9pt)
#set par(leading: 0.6em, spacing: 0.9em, justify:false)
#refno(1) J. Bensmail, C. Marcille, M. Orenga. #ur("https://dmtcs.episciences.org/articles/14963/download")[Pushing Vertices to Make Graphs Irregular]. DMTCS 27:3, \#7 (2025), Conjecture 2.6, p. 5. DOI: 10.46298/dmtcs.14963.

#refno(2) D. Rautenbach, L. Schwartze, F. Werner. #ur("https://doi.org/10.61091/ars167-10")[Coloring by pushing vertices]. Ars Combinatoria 167 (2026), 147–157.

#refno(3) Claude. #ur("https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000214-list-1-2-3-conjecture/tex/forms.tex")[Nonzero permanents and the List 1-2-3 Conjecture]. Anthropic, crypto-notes 000214 (2026), “The general counting criterion”, part (b).

#refno(4) H. Wu, N. Yang. #ur("https://arxiv.org/abs/2612.29378")[Proof of the Weighted Permanent Conjecture]. arXiv:2612.29378 (2026).

#refno(5) Z. He. #ur("https://api.datacite.org/dois/10.5281/zenodo.25065321")[Degree-bounded proper vertex pushes from the unsigned incidence matrix]. DataCite, 2026-12-10. #ur("https://zenodo.org/records/25065322")[原存档已移除]。仅据公开摘要说明先行结论及方法，不主张首证。
