# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Pelantová Conjecture 6 on the palindromic length of Sturmian words

## Original statement

    Let $u=u_0u_1\cdots$ be a one-sided infinite word over $\{0,1\}$. A factor of length $n$ is a contiguous block of $n$ letters starting at any position. The word $u$ is Sturmian if it has exactly $n+1$ distinct factors of length $n$ for every $n\ge 0$. Its slope $\alpha$ is the limiting proportion of $1$ in its prefixes.
    
    For a finite word $v$, let $|v|_{\mathrm{pal}}$ be the minimum number of nonempty palindromes whose concatenation is $v$. Write
    
    $$
    \mathrm{PL}_u(n)=\max\bigl\{|v|_{\mathrm{pal}}:v\text{ is a factor of }u\text{ of length }n\bigr\}.
    $$
    
    Prove or disprove the following conjecture. For every Sturmian word $u$ whose slope has bounded continued-fraction coefficients,
    
    $$
    \limsup_{n\to\infty}\frac{\mathrm{PL}_u(n)}{\ln n}>0.
    $$

## Source or original work

    Petr Ambrož and Edita Pelantová. A note on palindromic length of Sturmian sequences. arXiv:1808.08879v1 (27 August 2018). §1, Conjecture 6, printed p. 2. See §1, pp. 1–2, for palindromic length and its maximum over factors and §2, Eq. (1), p. 3, for the slope and Sturmian factor complexity.

## Definitions and assumptions

    The slope condition means that
    
    $$
    \alpha=\lim_{m\to\infty}\frac{\#\{i:0\le i<m,\ u_i=1\}}{m}
          =[0;a_1,a_2,\ldots],\qquad 1\le a_k\le B\quad(k\ge 1)
    $$
    
    for some integer $B\ge 1$ that may depend on $u$. The slope of a Sturmian word exists and is irrational. The limsup concerns integer lengths $n\ge 2$, and $\ln$ is the natural logarithm.
