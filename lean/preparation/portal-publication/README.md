# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do strict principal specializations with one fewer value than elements distinguish tree posets?

## Original statement

    For every integer $n\ge 2$, let $P$ and $Q$ be posets with exactly $n$ elements each. Suppose their undirected Hasse diagrams are trees. If their strict principal specializations satisfy $S_{n-1}(P)=S_{n-1}(Q)$, then $P$ and $Q$ are isomorphic as posets.

## Source or original work

    Jean-Christophe Aval, Karimatou Djenabou and Peter R. W. McNamara. Quasisymmetric functions distinguishing trees. Algebraic Combinatorics, volume six, issue three, 2023, pages 595 to 614. Conjecture Five dot Three in the principal specialization subsection of Open Problems, on printed page six hundred twelve.

## Definitions and assumptions

    For a finite poset $R$, the strict $R$-partition enumerator $\overline{K}_R(\mathbf{x})$ sums the weights $\prod_{r\in R} x_{g(r)}$ over all strictly order-preserving maps $g:R\to\mathbb{Z}_{>0}$. For a positive integer $k$, write $S_k(R)=\overline{K}_R(1,q,\ldots,q^{k-1})$ for the principal specialization obtained by substituting $x_i=q^{i-1}$ for $1\le i\le k$ and $x_i=0$ for $i>k$. Equivalently,
    $$
    S_k(R)=\sum_{\substack{f:R\to\{0,\ldots,k-1\}\\ a<_R b\,\Rightarrow\, f(a)<f(b)\ \text{for all }a,b\in R}}q^{\sum_{r\in R} f(r)}\in \mathbb{Z}[q].
    $$
    Strict order preservation means $f(a)<f(b)$ whenever $a<_R b$. There is only one isomorphism type on one element.
