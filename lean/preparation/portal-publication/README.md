# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 4 congruence conjecture for OEIS A338632

## Original statement

    Let $A(x)\in\mathbb{Q}[[x]]$, and for $j,r\geq 0$ define its finite continued-fraction truncations by
    $$
    T_{j,0}(A)=A(x),\qquad
    T_{j,r+1}(A)=A(x)-\frac{(2j+1)x}{T_{j+1,r}(A)}.
    $$
    The defining equation for OEIS A338632 requires $T_{0,r}(A)$ to converge coefficientwise to $1$. For every $n\geq 0$ there must be an $R\geq 0$ such that $[x^n]T_{0,r}(A)=[x^n]1$ for every $r\geq R$.
    
    Show that such an $A$ exists and that for every such $A$ and every $n\geq 2$, the ordinary coefficient $a(n)=[x^n]A(x)$ is an integer satisfying
    $$
    a(n)\equiv 2\pmod{4}.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A338632. The entry’s AUTHOR field is dated November 4, 2020. The first FORMULA line appears as a conjecture in the archived entry viewed on December 10, 2026.

## Definitions and assumptions

    All indices and depths are nonnegative integers. Division in the truncations uses formal power-series inversion. The degree-zero condition forces $A(0)=1$, so the denominators of a series satisfying the equation are units.
