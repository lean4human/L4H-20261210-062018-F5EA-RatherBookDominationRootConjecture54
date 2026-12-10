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

    Bilal Ahmad Rather, On roots of domination polynomials for friendship and book graphs, arXiv:2604.08998v2 (2 May 2026). §5, Conjecture 5.4(i)–(ii), printed and PDF p. 12. The graph and its domain are defined in §2, p. 3; the domination polynomial is defined in §1, p. 1. Theorem 2.3, p. 4, reproduces the formula of Alikhani, Brown and Jahari [7]. Taking $n=1$ gives $D(B_1,x)=x^2((x+2)^2+2)$, with no nonzero real zero. The proof of Theorem 5.1, p. 11, identifies $B_1=C_4$.

## Definitions and assumptions

    All graphs are finite, simple and undirected. The $n$ pages share precisely the common edge and its two endpoints, with all other vertices distinct. In particular $B_1=C_4$. A subset $S\subseteq V(G)$ is dominating if every vertex outside $S$ has a neighbor in $S$. The polynomial is
    $$D(G,x)=\sum_{\substack{S\subseteq V(G)\\ S\text{ dominates }G}}x^{|S|}.$$
    Each dominating subset contributes once. Root multiplicities are those of this polynomial over $\mathbb{R}$.

## Source attribution

Authors: Bilal Ahmad Rather

Location: Rather, arXiv:2604.08998v2, Conjecture 5.4(i)–(ii), §5 p. 12. Counterexample from Theorem 2.3, §2 p. 4, and the identification B₁=C₄, §5 p. 11. 猜想见第 12 页，反例由第 4 页定理 2.3 和第 11 页的书图识别直接得到。

Registration kind: `written-result`

Bilal Ahmad Rather stated the conjecture. The book-graph polynomial formula is due to S. Alikhani, J. I. Brown and S. Jahari (2016), cited as [7] in Rather. Its order-one specialization directly refutes the odd branch and the full positive-order claim. TrureTuring formalized the refutation in RatherBookRootRefutation.result at 60e05b8f00446405fcf3d4251896a4c004852ef7. This counterexample does not address the amended range n ≥ 2. Bilal Ahmad Rather 提出了猜想。原文引用 [7] 中 Alikhani、Brown 和 Jahari（2016）的公式，其一页特例直接否证奇数分支和完整的正整数阶命题。TrureTuring 在所引固定提交完成形式化否证。反例不涉及修订范围 n ≥ 2。

Previous manuscript commit: `43ec508f5b8c399285a9ace78523e1b5377ec58d`

## 中文题面

对每个整数 $n\ge 1$，设 $B_n$ 是由 $n$ 个四边形环 $C_4$ 沿同一条边粘合得到的书图。猜想断言，其普通支配多项式 $D(B_n,x)$ 按重数计算恰有四个实根，具体如下：

- 当 $n$ 为偶数时，$0$ 是二重根，在 $(-\infty,-2)$ 内恰有一个单根，在 $(-\tfrac12,0)$ 内恰有一个单根。
- 当 $n$ 为奇数时，$0$ 是二重根，在 $(-\tfrac12,0)$ 内恰有两个互不相同的单根。

在两种情形下，上述根均穷尽全部实根。该断言是否成立？

## 中文来源说明

Bilal Ahmad Rather，《On roots of domination polynomials for friendship and book graphs》，arXiv:2604.08998v2（2026 年 5 月 2 日）。 第 5 节猜想 5.4(i)–(ii)，印刷页及 PDF 第 12 页。图及其定义域见第 2 节第 3 页，支配多项式定义见第 1 节第 1 页。 第 4 页定理 2.3 引用 Alikhani、Brown 和 Jahari [7] 的书图支配多项式公式。取 $n=1$ 得 $D(B_1,x)=x^2((x+2)^2+2)$，所以没有非零实根。第 11 页定理 5.1 的证明指出 $B_1=C_4$。
