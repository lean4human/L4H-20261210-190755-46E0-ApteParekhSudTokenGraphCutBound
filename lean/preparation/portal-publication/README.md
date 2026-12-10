# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Apte–Parekh–Sud Conjecture 7 on the Token Graph Cut Bound (Unit Edge Weights)

## Original statement

    Let $G$ be a finite simple undirected graph on $n$ vertices with unit edge weights. The vertices of the $k$-token graph $F_k(G)$ are the $k$-element subsets of $V(G)$. Two subsets are adjacent exactly when one can be obtained from the other by moving a token along an edge of $G$ to an unoccupied vertex.
    
    Let $C(G)$ be the maximum, over all $S\subseteq V(G)$, of the number of edges with one endpoint in $S$ and the other in $V(G)\setminus S$. Let $M_k(G)$ be the maximum size of a matching of $G$ having at most $k$ edges. Write $A(F_k(G))$ for the real adjacency matrix of the token graph and $\lambda_{\min}$ for its least eigenvalue.
    
    Does the following inequality hold for every such $G$ and every integer $k$ with $1\le k\le\lfloor n/2\rfloor$?
    
    $$\lambda_{\min}(A(F_k(G)))\ \ge\ -\frac{C(G)+M_k(G)}{2}.$$

## Source or original work

    Anuj Apte, Ojas Parekh, and James Sud, Conjectured Bounds for 2-Local Hamiltonians via Token Graphs, arXiv:2506.03441v2 (27 May 2026). Appendix D.2, Conjecture 7, printed and PDF p. 39. Section 2.1, pp. 8–9, defines the cut and matching weights and the token graph. The source states the conjecture for positive edge weights. This target formalizes the unit-weight case.

## Definitions and assumptions

    The finite simple graph $G$ has unit weight on every edge. The integer $k$ satisfies $1\le k\le\lfloor n/2\rfloor$.
