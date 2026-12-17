# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Akhter–Jamil–Tomescu’s Randić conjecture for k-apex trees

## Original statement

    Let $k\ge 2$ and $n\ge 4k-1$ be integers. For every finite connected simple $k$-apex tree $G$ on $n$ vertices, Akhter, Jamil, and Tomescu conjectured
    $$
    R(G)\le \frac n2-\frac{5-2\sqrt6}{6}.
    $$
    Equality holds if and only if $G\in\widetilde{\mathcal G}_k^n$.

## Source or original work

    Naveed Akhter, Muhammad Kamran Jamil, and Ioan Tomescu, Extremal k-apex Trees for Randic Index, arXiv:1512.02127v1 (7 December 2015). Section 2, Conjecture 1, p. 5. The graph conventions and index are on pp. 1–2, and the equality family is defined at the start of Section 2, p. 4.

## Definitions and assumptions

    A graph $G$ is a $k$-apex tree if some set of exactly $k$ vertices has an induced tree on its complement and every set of fewer than $k$ vertices fails this condition. The smaller sets include the empty set.
    
    With $d_G(v)$ the degree of $v$ in $G$, the Randić index is
    $$
    R(G)=\sum_{\{u,v\}\in E(G)}\frac{1}{\sqrt{d_G(u)d_G(v)}}.
    $$
    The sum counts each unordered edge once. The family $\widetilde{\mathcal G}_k^n$ consists of the $k$-apex trees on $n$ vertices in which every vertex has degree two or three and exactly two edges have endpoints of different degrees.
