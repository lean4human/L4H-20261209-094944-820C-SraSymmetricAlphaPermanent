# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sra’s Koteljanskii inequality question for α-permanents of symmetrizable inverse M-matrices

## Original statement

    For every integer $n\geq 1$, every real symmetrizable inverse $M$-matrix $A$ of size $n\times n$, and every real $\alpha>0$ with $\alpha\notin\{\tfrac12,1\}$, is the set function $S\mapsto\operatorname{per}_{\alpha}(A_S)$ log-supermodular? In other words, does the following inequality hold for all $S,T\subseteq[n]$?
    
    $$
    \operatorname{per}_{\alpha}(A_S)\operatorname{per}_{\alpha}(A_T)\leq \operatorname{per}_{\alpha}(A_{S\cup T})\operatorname{per}_{\alpha}(A_{S\cap T}).
    $$

## Source or original work

    Suvrit Sra, A Koteljanskii inequality for permanents, arXiv:2609.39979v1 (2026). Section 4(b), p. 6. Equation (3.1) on p. 5 defines the α-permanent.

## Definitions and assumptions

    Write $[n]=\{1,\ldots,n\}$ and $A_S=A[S,S]$ for the principal submatrix with row and column set $S$. An inverse $M$-matrix $A=(a_{ij})$ has nonnegative entries, is invertible, and has $(A^{-1})_{ij}\leq 0$ for $i\ne j$. Symmetrizability means that there is a diagonal matrix $D$ with strictly positive diagonal entries such that $DAD^{-1}$ is symmetric.
    
    $$
    \operatorname{per}_{\alpha}(A_S)=\sum_{\pi\in\operatorname{Sym}(S)}\alpha^{c(\pi)}\prod_{i\in S}a_{i,\pi(i)},
    $$
    
    In the sum, $\operatorname{Sym}(S)$ consists of all permutations of $S$, and $c(\pi)$ counts all cycles, including fixed points. The empty principal submatrix has $\alpha$-permanent $1$.
