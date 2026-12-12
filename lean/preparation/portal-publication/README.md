# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős and Graham’s question on infinitely many reducible harmonic fractions

## Original statement

    For a positive integer $n$, let $L_n=\operatorname{lcm}(1,\ldots,n)$ and define $a_n$ by $\sum_{k=1}^{n}\frac{1}{k}=\frac{a_n}{L_n}$. Are there infinitely many positive integers $n$ for which $\gcd(a_n,L_n)>1$?

## Source or original work

    Paul Erdős and Ronald L. Graham, Old and New Problems and Results in Combinatorial Number Theory, Monographies de L’Enseignement Mathématique 28, 1980. Section 4, Unit Fractions, printed page 34 (PDF page 30), the second infinitude clause in the sentence beginning “If we set”. It asks about a common divisor greater than one.

## Definitions and assumptions

    Each $k$ with $1\le k\le n$ divides $L_n$, so $a_n=\sum_{k=1}^{n}(L_n/k)$ is a positive integer. If $d_n$ denotes the denominator in lowest terms, then $d_n=L_n/\gcd(a_n,L_n)$.
