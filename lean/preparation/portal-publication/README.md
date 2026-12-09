# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guha et al.’s multilayer percolation determinant root uniqueness conjecture for finitely supported degree distributions

## Original statement

    Let $M\geq 1$ be the number of layers and let $p=(p_k)_{k\geq 0}$ be a finitely supported degree distribution for the underlying configuration-model random graph. All layers use the same site-occupation probability $q$. For $1\leq i,j\leq M$, define the entries of the real $M\times M$ matrix $A(q)$ by
    
    $$
    A_{ij}(q)=\delta_{ij}
    -C\left(\binom{M}{j}-\binom{M-i}{j}\right)q^j(1-q)^{M-j}.
    $$
    
    Here $\delta_{ij}$ is the Kronecker delta and $\binom{n}{j}=0$ when $j>n$. For every such $M$ and $p$ with positive mean degree and $C>1$, does $\det A(q)=0$ have exactly one real solution $q\in[0,1]$?

## Source or original work

    Saikat Guha, Donald Towsley, Philippe Nain, Çağatay Çapar, Ananthram Swami, Prithwish Basu, Spanning connectivity in a multilayer network and its relationship to site-bond percolation, arXiv:1402.7057v4 (27 May 2016), Phys. Rev. E 93, 062310, DOI 10.1103/PhysRevE.93.062310. §II, p. 5, first paragraph continuing Eq. (5). The conjecture is repeated at the end of Appendix C, p. 15. The definition of A(q) and C is in Eq. (3), p. 4.

## Definitions and assumptions

    The degree support is finite, $p_k\geq 0$ for every $k\geq 0$, and $\sum_{k\geq 0}p_k=1$. Use the mean degree and the ratio from Eq. (3)
    
    $$
    z=\sum_{k\geq 0} k p_k,\qquad
    C=\frac{\sum_{k\geq 0}(k-1)k p_k}{z}.
    $$
    
    Assume $z>0$ and $C>1$.
