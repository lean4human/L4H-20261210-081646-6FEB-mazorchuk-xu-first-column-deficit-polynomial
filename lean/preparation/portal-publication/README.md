# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mazorchuk–Xu conjecture on counting by first-column deficit

## Original statement

    For a nonnegative integer $n$, put $T(n)=\{(a,b)\in\mathbb Z^2:0\le a\le b\le n\}$. A subset $Y\subseteq T(n)$ satisfies Condition $(\star)$ if, whenever $(a,b),(c,d),(e,f)\in Y$ with $a\le c\le b$, $a\le e\le b$, $b\le d$, and $b\le f$, it contains $(\max(c,e),\max(d,f))$ and, if $b<\min(d,f)$, also contains $(b+1,\min(d,f))$.
    
    For $0\le k\le n+1$, let $r(n,k)$ count the subsets satisfying Condition $(\star)$ that contain exactly $k$ points with first coordinate zero. Is it true that for every nonnegative integer $i$ there is a polynomial $P_i\in\mathbb Q[X]$ of degree exactly $2i$ and leading coefficient $1/i!$ such that
    $$
    P_i(n)=r(n,n+1-i)
    $$
    for every nonnegative integer $n$ with $i\le n+1$?

## Source or original work

    Volodymyr Mazorchuk and Shuoyang Xu, On the number of cokernel-closed additive subcategories for uniformly oriented A_n quivers, arXiv:2610.07999v2 (17 October 2026), DOI 10.48550/arXiv.2610.07999. §5.7, “Conjecture”, printed and PDF p. 21. See the introduction, p. 3, for the fixed-deficit quantifier, §3, p. 4, for Condition (⋆), and §5.1, p. 13, for r(n,k) and its domain.

## Definitions and assumptions

    The three points in Condition $(\star)$ may coincide. Empty subsets and empty rows are allowed. The deficit $i$ is the number of missing points in the first column. The identity includes the boundary $i=n+1$, where that column is empty.
