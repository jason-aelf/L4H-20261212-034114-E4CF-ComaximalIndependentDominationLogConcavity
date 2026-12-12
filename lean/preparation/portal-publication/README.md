# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Log-concavity of independent domination polynomials of reduced comaximal graphs

## Original statement

    For each integer $n\ge 2$, let $G_n=\mathcal G(\mathbb Z/n\mathbb Z)$ and write its independent domination polynomial as
    $$
    D_i(G_n;x)=\sum_{j\ge 0} a_j(n)x^j.
    $$
    Here $a_j(n)$ counts independent dominating vertex sets of size $j$. Such a set contains no adjacent pair, and each vertex outside it has a neighbor in it.
    
    Is the coefficient sequence log-concave for every $n$? That is, for all integers $n\ge 2$ and $j\ge 0$, does
    $$
    a_j(n)a_{j+2}(n)\le a_{j+1}(n)^2
    $$
    hold? Every degree is retained, with coefficient zero at each absent degree.

## Source or original work

    Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, arXiv:2611.08022v1, 5 November 2026. Section Seven, Problem Seven dot Three, the independent domination polynomial and log-concavity. The middle identity of Theorem Five dot Five specifies the polynomial.

## Definitions and assumptions

    Write $R=\mathbb Z/n\mathbb Z$. The vertex set of $G_n$ is $R\setminus(U(R)\cup J(R))$, where $U(R)$ is the unit group and $J(R)$ the Jacobson radical. Distinct vertices $a,b$ are adjacent if $Ra+Rb=R$.
    
    Let $P$ be the set of distinct prime divisors of $n$ and put $r=\prod_{p\in P}p$. The types are the nonempty proper subsets $A$ of $P$, with sizes
    $$
    w_n(A)=\frac{n}{r}\prod_{p\in P\setminus A}(p-1).
    $$
    A family of types is intersecting if every two members meet, and is maximal if no further type can be added while preserving this property. In the notation of Theorem 5.5,
    $$
    D_i(G_n;x)=
    \sum_{\mathcal F\ \mathrm{maximal\ intersecting}}
    x^{\sum_{A\in\mathcal F} w_n(A)}.
    $$
    Each family contributes once, so equal exponents add their contributions. When $n$ is a prime power, $G_n$ has no vertices. Its unique independent dominating set is empty, giving $D_i(G_n;x)=1$.
