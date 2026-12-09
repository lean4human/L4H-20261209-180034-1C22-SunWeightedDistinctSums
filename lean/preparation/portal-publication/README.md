# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun’s Conjecture 4.9 on the weighted distinct-sum bound

## Original statement

    Let $n$ be a positive integer and let $F$ be a field. Set $p(F)=+\infty$ if $F$ has characteristic zero and $p(F)=p$ if $F$ has prime characteristic $p$. Assume $p(F)>n+1$. Let $\delta_{n,3}$ equal $1$ when $n=3$ and $0$ otherwise. For any finite subset $A\subseteq F$ with $|A|\ge n+\delta_{n,3}$, define
    $$
    S(A)=\left\{\sum_{k=1}^{n} k a_k \;\middle|\; a_1,\ldots,a_n\in A \text{ are pairwise distinct}\right\}.
    $$
    
    Does
    $$
    |S(A)|\ge \min\left\{p(F),\ (|A|-n)\frac{n(n+1)}{2}+\frac{n(n^2-1)}{6}+1\right\}
    $$
    hold for every such $n$, $F$, and $A$?

## Source or original work

    Zhi-Wei Sun, “On permutations of {1, …, n} and related topics”, Journal of Algebraic Combinatorics 54 (2021), 893–912, DOI 10.1007/s10801-021-01028-8. arXiv:1811.10503v6 (24 March 2021). Section 4, Conjecture 4.9, printed and PDF p. 18, equations (4.8) and (4.9) in arXiv:1811.10503v6.

## Definitions and assumptions

    The coefficient $k$ is interpreted in $F$ via the natural map from the natural numbers. The tuples are ordered, and $|S(A)|$ counts distinct sum values.
