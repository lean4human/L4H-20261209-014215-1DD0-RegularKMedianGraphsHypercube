# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yan–Xie–Huang–Xu Problem 5.1 on regular k-median graphs and hypercubes

## Original statement

    Let $G=(V,E)$ be a finite connected simple undirected graph and let $r,k$ be integers with $r\ge 0$ and $1\le k\le |V|$. Suppose every vertex has degree $r$ and $G$ has at least $k$ medico vertices. Must $G$ be isomorphic to the $r$-dimensional hypercube $Q_r$?

## Source or original work

    Meilin Yan, Yan-Ting Xie, Zhaoman Huang, Shou-Jun Xu, “Modularity and hypercube characterizations for k-median graphs,” arXiv:2612.06800v1 (2026). §5, Problem 5.1, printed p. 13.

## Definitions and assumptions

    For vertices $a,b\in V$, let $I_G(a,b)$ be the set of vertices on shortest paths from $a$ to $b$. A vertex $\mu$ is a medico if $I_G(\mu,x)\cap I_G(\mu,y)\cap I_G(x,y)$ consists of exactly one vertex for every $x,y\in V$. The cube $Q_r$ has vertex set $\{0,1\}^r$ and edges between strings differing in exactly one coordinate. In particular, $Q_0$ has one vertex.
