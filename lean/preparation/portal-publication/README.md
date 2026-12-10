# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schulte's OEIS A208342 conjecture on coefficients of a jointly generated polynomial pair

## Original statement

    Let $u(n,x)$ and $v(n,x)$ be the polynomials with nonnegative integer coefficients in the joint recurrence below. Write $T(n,k)=[x^{k-1}]u(n,x)$ for the coefficient of $x^{k-1}$ in the first polynomial.
    
    Prove that for every pair of positive integers $n,k$ with $1\le k\le n$,
    $$
    T(n,k)=\sum_{j=0}^{\left\lfloor (k-1)/2\right\rfloor}
    \binom{k-1-j}{j}\binom{n-k+j}{j}.
    $$

## Source or original work

    Werner Schulte, contribution to Clark Kimberling's OEIS A208342, The On-Line Encyclopedia of Integer Sequences, 7 March 2017. NAME, the initial joint recurrence in FORMULA, and the final FORMULA entry marked “(conjectured)”.

## Definitions and assumptions

    The initial polynomials are $u(1,x)=v(1,x)=1$. For every integer $n\ge 2$, the recurrence is
    $$
    \begin{aligned}
    u(n,x)&=u(n-1,x)+xv(n-1,x),\\
    v(n,x)&=xu(n-1,x)+xv(n-1,x).
    \end{aligned}
    $$
    The binomial coefficients $\binom{a}{b}$ have their usual natural-number meaning, including zero when $b>a$.
