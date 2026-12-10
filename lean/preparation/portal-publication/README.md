# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rather’s book-graph domination-root conjecture (Conjecture 5.4)

## Original statement

    For every integer $n\ge 1$, let $B_n$ be the book graph formed by identifying a common edge in $n$ copies of the four-cycle $C_4$. The conjecture asserts that its ordinary domination polynomial $D(B_n,x)$ has exactly four real roots counted with multiplicity, as follows:
    
    - If $n$ is even, $0$ is a double root, there is one simple root in $(-\infty,-2)$, and one simple root in $(-\tfrac12,0)$.
    - If $n$ is odd, $0$ is a double root, and there are two distinct simple roots in $(-\tfrac12,0)$.
    
    These are all the real roots in each case. Is this assertion true?

## Source or original work

    Bilal Ahmad Rather, On roots of domination polynomials for friendship and book graphs, arXiv:2604.08998v2 (2 May 2026). §5, Conjecture 5.4(i)–(ii), printed and PDF p. 12. The graph and its domain are defined in §2, p. 3; the domination polynomial is defined in §1, p. 1.

## Definitions and assumptions

    All graphs are finite, simple and undirected. The $n$ pages share precisely the common edge and its two endpoints, with all other vertices distinct. In particular $B_1=C_4$. A subset $S\subseteq V(G)$ is dominating if every vertex outside $S$ has a neighbor in $S$. The polynomial is
    $$D(G,x)=\sum_{\substack{S\subseteq V(G)\\ S\text{ dominates }G}}x^{|S|}.$$
    Each dominating subset contributes once. Root multiplicities are those of this polynomial over $\mathbb{R}$.
