# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dyadic denominator bound for the limiting Kasteleyn sums

## Original statement

    Prove that for every pair of integers $c_1,c_2$ with $1\le c_2<c_1$,
    
    $$
    H_\infty(c_1,c_2)\in 2^{-2c_1-2c_2+2}\mathbb{Z}.
    $$

## Source or original work

    Melda Akyazi-Zavadski, Nathanaël Berestycki, and Sunil Chhita. On Romik’s rationality conjectures for critical percolation. Preprint, November 2026. Conjecture Six dot One and Equation Six dot Two on printed page thirty-nine.

## Definitions and assumptions

    The authors define $H_\infty(c_1,c_2)$ as the limit of the auxiliary sum $H_N(c_1,c_2)$ as $N$ tends to infinity. This sum occurs in the inverse Kasteleyn matrix formulas. The limiting value has the following closed form in the paper, with the summand denoted by $T$.
    
    $$
    \begin{aligned}
    H_\infty(c_1,c_2)
    &=\frac{(-1)^{c_1-1}(3c_1-1)(3c_2-1)(c_1-c_2)}
            {2^{2c_1-1}(c_1+c_2)!}\\
    &\quad{}\times\left[(c_1+1)\prod_{k=c_1-2c_2+2}^{2c_1-c_2-2} k
                      +\sum_{j=1}^{c_2-1} T(c_1,c_2,j)\right].
    \end{aligned}
    $$
    
    $$
    \begin{aligned}
    T(c_1,c_2,j)
    &=\frac{(-1)^{j+1} C_{c_1-1}\,X_1(c_1,j)\,j\,
            (2c_1-c_2-2)!\,(c_1+j-2)!\,(2j)!}
           {2^{2j+2}(j+1)!\,(2c_1-j-2)!\,j!\,(2j-1)}\\
    &\quad{}\times\prod_{k=c_1-2c_2+2}^{c_1-2j-1} k.
    \end{aligned}
    $$
    
    $$
    \begin{aligned}
    X_1(c_1,j)={}&-12c_1^3-6c_1^2(4j-3)
        -2c_1(12j^2-10j-1)\\
    &-2(3j+2)(2j-1)(j-1).
    \end{aligned}
    $$
    
    Here $C_n=\frac{1}{n+1}\binom{2n}{n}$ is the Catalan number. Products range over all integers between their displayed endpoints, inclusive. An empty product is $1$ and an empty sum is $0$.
