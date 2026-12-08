# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McCormack and Zelinsky’s Question 42 on near-perfect and strongly pseudoperfect numbers

## Original statement

    Does there exist a positive integer $n$ that is both near-perfect and strongly pseudoperfect?
    
    A positive integer $n$ is near-perfect if some positive proper divisor $k$ can be removed from the set of its positive proper divisors so that the remaining divisors sum to $n$.
    
    A positive integer $n$ is pseudoperfect if a subset $S_0$ of its positive proper divisors sums to $n$. It is strongly pseudoperfect if it is pseudoperfect and there is a subset $S_1$ of its positive divisors such that
    $$\sum_{d\in S_1}d=2n,\qquad d\in S_1\iff n/d\in S_1\quad\text{for every positive divisor }d\text{ of }n.$$
    
    The near-perfect condition and the strongly pseudoperfect condition may use different omissions. The strongly pseudoperfect definition permits either inclusion or omission of the pair $\{1,n\}$ when $n>1$.

## Source or original work

    Tim McCormack and Joshua Zelinsky, “Weighted Versions of the Arithmetic-Mean-Geometric Mean Inequality and Zaremba’s Function”, arXiv:2312.11661v4 (14 September 2026), §4, p. 18, Question 42. The same question is Question 43 in versions 1–3.

## Definitions and assumptions

    All divisors are positive. A proper divisor is strictly less than $n$. Each divisor contributes at most once to each sum.
