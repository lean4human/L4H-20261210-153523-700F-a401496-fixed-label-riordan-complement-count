# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mwafise’s counting conjectures for Riordan graphs with fixed-label Riordan complements

## Original statement

    A simple graph on the fixed vertex labels $1,\ldots,n$ is a labeled Riordan graph if there are $g,f\in\mathbb F_2[[t]]$ with $f(0)=0$ such that, for $1\le j<i\le n$, the adjacency entry at $(i,j)$ is $[t^{i-2}]\bigl(g(t)f(t)^{j-1}\bigr)$. Let $a(n)$ count the distinct graphs on these labels for which the graph and its complement on the same labels both satisfy this condition. Count each graph once, regardless of how many power-series pairs present it.
    
    Let $B(m)=\sum_{i=0}^{m-1}2^{b_i-1}$, where $b_i=i+\lfloor i/2\rfloor+1$ lists the positive integers not divisible by $3$, starting at index $0$. For $m\ge 1$, we have $B(m)=\mathrm{A113836}(m)$.
    
    Prove the following formulas from OEIS A401496, with the initial values $a(1)=1$ and $a(2)=2$.
    
    1. Two-step recurrence. For every $n\ge 3$,
    $$a(n)=8a(n-2)-4.$$
    
    2. First difference and finite sum. For every $n\ge 1$,
    $$a(n+1)-a(n)=2^{\lfloor 3(n-1)/2\rfloor},\qquad a(n)=1+\sum_{k=1}^{n-1}2^{\lfloor 3(k-1)/2\rfloor}.$$
    
    3. Relation to A113836. For every $n\ge 2$,
    $$a(n)=B(n-1)+1.$$
    
    4. Even and odd indices.
    $$a(2k)=\frac{10\cdot 8^{k-1}+4}{7}\quad(k\ge 1),\qquad a(2k+1)=\frac{3\cdot 8^k+4}{7}\quad(k\ge 0).$$
    
    5. Ordinary generating function.
    $$\sum_{n\ge 1} a(n)x^n=\frac{x(1-2x)(1+3x)}{(1-x)(1-8x^2)}.$$

## Source or original work

    Arnauld Mesinga Mwafise, OEIS A401496, revision 9, FORMULA, all five conjecture paragraphs. The entry heading, DATA, and OFFSET give the fixed-label count and its initial values. The graph definition is in OEIS A401493, revision 10, COMMENTS.

## Definitions and assumptions

    The labels are fixed under complementation. The graph and its complement may use different pairs of series. The condition $f(0)=0$ is the only restriction on the two series. Counting is by equality of graphs on the fixed labels. All indices in the formulas are integers in the indicated ranges. Empty sums are zero, the recurrence and difference use integer arithmetic, and the even and odd formulas use rational arithmetic. The generating-function identity is in $\mathbb Q[[x]]$ with zero constant term.
    
    The parity paragraph prints “108^(k-1)” and “38^k”. This formulation takes them to mean $10\cdot8^{k-1}$ and $3\cdot8^k$. Reading them as powers with bases $108$ and $38$ conflicts with the entry’s values $a(4)=12$ and $a(3)=4$. Author confirmation of this interpretation has not been verified.
