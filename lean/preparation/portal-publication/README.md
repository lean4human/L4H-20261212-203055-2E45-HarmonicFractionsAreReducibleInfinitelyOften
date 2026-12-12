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

## Source attribution

Authors: Paul Erdős, Ronald L. Graham

Location: Section 4, Unit Fractions, printed page 34 (PDF page 30), the second infinitude clause in the sentence beginning “If we set”. It asks about a common divisor greater than one.

Peter Shiu’s Theorem 2 proves the infinite family from prime three and leading digit two. Thomas F. Bloom credits Stefan Steinerberger with the base-three argument. Alexander Wilms formally verified the relevant prime divisibility criterion through Palomar. Wouter van Doorn’s Corollary 2 gives a separate proof through infinitely many strict drops in the reduced denominator. Laughing Bear provided a direct Lean proof script at the pinned revision of Formal Conjectures pull request 8217. Its first upstream build attempt requires approval.

Previous manuscript commit: `c74fc572e6fd6646d6be223a6b2f5e17bbbf85fb`

## 中文题名

埃尔德什和格雷厄姆的调和数通分可约无穷性问题

## 中文题面

对正整数 $n$，令 $L_n=\operatorname{lcm}(1,\ldots,n)$，并由 $\sum_{k=1}^{n}\frac{1}{k}=\frac{a_n}{L_n}$ 定义 $a_n$。是否有无穷多个正整数 $n$ 满足 $\gcd(a_n,L_n)>1$？

## 中文假设

每个满足 $1\le k\le n$ 的整数 $k$ 都整除 $L_n$，所以 $a_n=\sum_{k=1}^{n}(L_n/k)$ 是正整数。记既约分母为 $d_n$，则 $d_n=L_n/\gcd(a_n,L_n)$。

## 中文来源说明

Paul Erdős、Ronald L. Graham，《组合数论中的新旧问题与结果》，Monographies de L’Enseignement Mathématique 第 28 册，1980 年。第 4 节“单位分数”，印刷第 34 页（PDF 第 30 页），“If we set”起首句的第二个无穷性子问，询问最大公因数大于一。
