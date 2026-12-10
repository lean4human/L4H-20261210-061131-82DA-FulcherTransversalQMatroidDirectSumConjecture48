# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fulcher’s Conjecture 4.8 on direct sums of transversal q-matroids

## Original statement

    Let $M_1$ and $M_2$ be the transversal $q$-matroids presented by $\mathcal{X}_1$ and $\mathcal{X}_2$. Prove that their direct sum $M_1\oplus M_2$ is presented by the indexed family
    $$
    \mathcal{X}_1\oplus\mathcal{X}_2
    =(A_1\oplus E_2,\ldots,A_k\oplus E_2,E_1\oplus B_1,\ldots,E_1\oplus B_\ell).
    $$
    
    Equivalently, for every subspace $U\le E_1\oplus E_2$, prove
    $$
    r_{\mathcal{X}_1\oplus\mathcal{X}_2}(U)
    =\min_{W\le U}\bigl(r_{\mathcal{X}_1}(\pi_1 W)+r_{\mathcal{X}_2}(\pi_2 W)+\dim_F U-\dim_F W\bigr),
    $$
    where $\pi_1,\pi_2$ are the projections onto the two summands and $\pi_i W$ denotes the image of $W$ under $\pi_i$.

## Source or original work

    Andrew Fulcher, A cyclic flat embedding theorem for transversal q-matroids, arXiv:2603.13550v1 (13 March 2026), DOI 10.48550/arXiv.2603.13550. §4, Conjecture 4.8, printed and PDF p. 11. The proposed presentation is defined in Notation 4.3 (p. 9).

## Definitions and assumptions

    Let $F=\mathbb{F}_q$ be any finite field and let $E_1,E_2$ be finite-dimensional vector spaces over $F$. Let $\mathcal{X}_1=(A_1,\ldots,A_k)$ and $\mathcal{X}_2=(B_1,\ldots,B_\ell)$ be arbitrary finite indexed families of subspaces of $E_1$ and $E_2$, respectively. Repeated subspaces retain their separate indices.
    
    For a family $\mathcal{X}=(X_i)_{i\in I}$ on a vector space $E$, a subspace $T\le E$ is a partial $q$-transversal when, for every linear basis $S$ of $T$, there is an injection $f:S\to I$ with $b\notin X_{f(b)}$ for every $b\in S$. These subspaces are the independent subspaces of the transversal $q$-matroid presented by $\mathcal{X}$. Write $r_{\mathcal{X}}(U)$ for the largest dimension of a partial $q$-transversal contained in $U$.
