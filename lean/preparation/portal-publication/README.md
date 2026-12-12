# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Apte–Parekh–Sud Conjecture 7 on the Weighted Token Graph Cut Bound

## Original statement

    Let $G=(V,E,w)$ be a finite simple undirected graph on $n$ vertices with positive real edge weights $w\colon E\to\mathbb{R}_{>0}$. The vertices of the $k$-token graph $F_k(G)$ are the $k$-element subsets of $V$. Two subsets are adjacent exactly when one can be obtained from the other by moving a token along an edge of $G$ to an unoccupied vertex. Each token edge inherits the weight of the original edge used in that move.
    
    Let $C(G)$ be the maximum, over all $S\subseteq V$, of the total weight of the edges with one endpoint in $S$ and the other in $V\setminus S$. Let $M_k(G)$ be the maximum total weight of a matching of $G$ with at most $k$ edges. Write $A(F_k(G))$ for the real weighted adjacency matrix, with inherited weights on adjacent pairs and zeros elsewhere, and write $\lambda_{\min}(A(F_k(G)))$ for its least eigenvalue.
    
    Does the following inequality hold for every such $G$ and every integer $k$ with $1\le k\le\lfloor n/2\rfloor$?
    
    $$\lambda_{\min}(A(F_k(G)))\ge -\frac{C(G)+M_k(G)}{2}.$$

## Source or original work

    Anuj Apte, Ojas Parekh, and James Sud, Conjectured Bounds for 2-Local Hamiltonians via Token Graphs, arXiv:2506.03441v2 (27 May 2026). Appendix D, in the subsection on upper bounds based on maximum cut, Conjecture 7 on page 39 of both the printed paper and the PDF. The graph theory subsection of Section Two, on pages 8 and 9, defines positive edge weights, maximum cut weight, maximum matching weight with an edge limit, and weighted token graphs.

## Definitions and assumptions

    The graph $G=(V,E,w)$ is finite, simple and undirected, with $n=|V|$ and $w(e)>0$ for every $e\in E$. The integer $k$ satisfies $1\le k\le\lfloor n/2\rfloor$.

## Source attribution

Authors: Anuj Apte, Ojas Parekh, James Sud

Location: Appendix D, in the subsection on upper bounds based on maximum cut, Conjecture 7 on page 39 of both the printed paper and the PDF. Page 8 defines the cut and matching weights for positive edge weights. Page 9 gives the spectral notation and Definition 1 of the weighted token graph.

Anuj Apte, Ojas Parekh, and James Sud posed Conjecture 7 for arbitrary positive real edge weights. TrureTuring formalized a counterexample with unit edge weights in lines 966 through 972 at revision 5f1bb01d92f79c036c93b564d2a7931573620ef4. The witness is a five-cycle blow-up on 200 vertices with 100 tokens. At unit edge weights the two weight maxima count edges and the weighted token adjacency matrix is the ordinary adjacency matrix. This witness refutes the full conjecture.

Previous manuscript commit: `abb4580d0aef7db5ce89c8718f7811bc37ffb7b0`

## 中文题面

设 $G=(V,E,w)$ 是有 $n$ 个顶点的有限无向简单图，边权 $w\colon E\to\mathbb{R}_{>0}$ 为正实数。$k$ 代币图 $F_k(G)$ 的顶点是 $V$ 的所有 $k$ 元子集。两个子集相邻，当且仅当从其中一个沿 $G$ 的一条边将一枚代币移到未占用的顶点即可得到另一个。代币图中这条边的权重等于此次移动所用的原图边权。

对每个 $S\subseteq V$，求一端在 $S$、另一端在 $V\setminus S$ 的所有边的权重之和。记 $C(G)$ 为该和的最大值，记 $M_k(G)$ 为 $G$ 中至多含 $k$ 条边的匹配的最大总权重。记 $A(F_k(G))$ 为代币图的实加权邻接矩阵，相邻位置取继承的边权，其余位置取零。记 $\lambda_{\min}(A(F_k(G)))$ 为该矩阵的最小特征值。

对每个这样的 $G$ 及每个满足 $1\le k\le\lfloor n/2\rfloor$ 的整数 $k$，下式是否成立？

$$\lambda_{\min}(A(F_k(G)))\ge -\frac{C(G)+M_k(G)}{2}.$$

## 中文假设

$G=(V,E,w)$ 是有限无向简单图，$n=|V|$，每条边 $e\in E$ 的权重均满足 $w(e)>0$。整数 $k$ 满足 $1\le k\le\lfloor n/2\rfloor$。

## 中文来源说明

Anuj Apte、Ojas Parekh 与 James Sud，《Conjectured Bounds for 2-Local Hamiltonians via Token Graphs》，arXiv:2506.03441v2（2026 年 5 月 27 日）。附录 D 第二小节“基于最大割的上界”，猜想 7，印刷页和 PDF 均为第 39 页。第二节第一小节“图论”第 8 至 9 页定义正边权、最大割权重、限制边数的最大匹配权重以及加权代币图。

## Mathematical value

The conjecture proposes a combinatorial lower bound on the least weighted adjacency eigenvalue of a token graph using the maximum cut weight and the maximum matching weight under an edge-count cap. Corollary 12 in the paper derives a conditional upper bound on the maximum energy of the XY Hamiltonian.

## 中文价值说明

猜想试图用最大割权重和限制边数后的最大匹配权重，给出加权代币图邻接矩阵最小特征值的组合下界。原论文的推论 12 据此推导了 XY 哈密顿量最大能量的条件上界。
