# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mane’s Conjecture 6.5 on the limit superior of positive-index Fibonacci root amplitudes

## Original statement

    For every even integer $k\ge 2$, the limit superior $\limsup_{n\to\infty}\zeta_{n,k}$, taken over positive integer indices, equals the unique real solution $z>1$ of the equation
    $$
    \frac{z}{(z-1)^{k+1}}=\frac{k^k}{(k+1)^{k+1}}.
    $$

## Source or original work

    S. R. Mane, Identically vanishing k-generalized Fibonacci polynomials, arXiv:2507.11596v4, 2026. Section Six, Conjecture Six dot Five and Equation Six dot Five, printed page twenty. The root amplitude is defined on printed page nineteen.

## Definitions and assumptions

    Let $k\ge 2$ be an even integer. The order-$k$ generalized Fibonacci polynomials have initial values $F_{1,k}(x)=1$ and $F_{m,k}(x)=0$ for integers $2-k\le m\le 0$. For the positive indices, use the recurrence
    $$
    F_{n,k}(x)=\sum_{j=1}^{k} x^{k-j} F_{n-j,k}(x) \qquad (n\ge 2).
    $$
    
    For each positive integer $n$, let $\zeta_{n,k}$ be the maximum of $\lvert x\rvert^k$ over all nonzero complex roots $x$ of $F_{n,k}$. Set $\zeta_{n,k}=0$ when there are no nonzero roots, with the same convention for an identically zero polynomial.
