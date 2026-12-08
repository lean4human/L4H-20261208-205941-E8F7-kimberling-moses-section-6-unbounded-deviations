# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kimberling–Moses conjecture on unbounded deviations in a complementary equation with advanced subscripts

## Original statement

    Let $u,v,k$ be integers satisfying $1\le u\le v$ and $k\ge1$, with at least one of $u>1$ and $v>1$. Let $a,b:\mathbb{N}_0\to\mathbb{Z}_{>0}$ be strictly increasing sequences whose ranges partition the positive integers. Suppose $b_0=1$ and
    $$
    a_n=u b_n+v b_{n+k}\qquad(n\ge0).
    $$
    Set $d_n=a_n-(u+v+1)n$. Kimberling and Moses conjecture that both of the following hold for every such choice of parameters and solution.
    
    1. For every $L\in\mathbb{Z}$, there is an $n\in\mathbb{N}_0$ with $d_n<L$.
    2. For every $U\in\mathbb{Z}$, there is an $n\in\mathbb{N}_0$ with $U<d_n$.

## Source or original work

    Clark Kimberling and Peter J. C. Moses, Complementary Equations with Advanced Subscripts, Journal of Integer Sequences 24 (2021), Article 21.3.3. §6, printed p. 16, paragraph after Table 5 (“if u > 1 or v > 1, then both min and max are unbounded”), and p. 17, paragraph after Conjecture 20. The equation and ordered parameter range are on p. 15, equation (17).

## Definitions and assumptions

    Here $\mathbb{N}_0=\{0,1,2,\ldots\}$ and $c=0$ in equation (17). The parameter range follows the explicit $1\le u\le v$ at the start of §6. Table 5 also lists some examples with $u>v$. The coefficients attach to different indices, and the table gives separate rows for the two orders. The two inequalities can have different witness indices. The paper invokes Theorem 1 for unique solvability when $c\ge 2-u-v$, which covers $c=0$ here.
