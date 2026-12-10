# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s divisibility-by-3 conjecture for OEIS A320949

## Original statement

    Prove that there exists a formal power series $A(x)\in\mathbb{Q}[[x]]$ with $A(0)=1$ satisfying
    $$
    \sum_{j=0}^{\infty}\frac{(1+x)^{j^2}}{(1+A(x))^{j+1}}=1.
    $$
    For every such series, prove that each positive-degree coefficient is an integer multiple of 3. Explicitly,
    $$
    \text{For each }n\ge 1,\qquad \exists z\in\mathbb{Z},\quad [x^n]A(x)=3z.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A320949 (2018), revision 12 (25 November 2018), FORMULA.

## Definitions and assumptions

    Here $[x^n]$ extracts the ordinary coefficient of degree $n$. Because $1+A(x)$ has constant coefficient 2, its inverse is defined in $\mathbb{Q}[[x]]$. Interpret the sum coefficientwise in the usual topology on $\mathbb{Q}$. For each $k\ge 0$, the finite subsums of the $x^k$ coefficients converge to $[x^k]1$. In the equality $[x^n]A(x)=3z$, regard the integer $3z$ as a rational number.
