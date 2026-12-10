# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Qubit maximizers of the imaginary part of Bargmann invariants

## Original statement

    Let $n\ge 3$ and let $\Psi=(\psi_0,\ldots,\psi_{n-1})$ be an ordered tuple of unit vectors in $\mathbb C^2$. Put $\rho_j=\psi_j\psi_j^\dagger$ and define $\Delta_n(\Psi)=\operatorname{Tr}(\rho_0\cdots\rho_{n-1})$, with the product taken in the displayed order. Set
    
    $$
    \tau_n=\frac{\cos^n(\pi/n)}{\cos^{n-1}\!\bigl(\pi/[2(n-1)]\bigr)},\qquad
    t_n=\frac{1-\tan\!\bigl(\pi/[2(n-1)]\bigr)/\tan(\pi/n)}{2},\qquad
    v_j=\begin{pmatrix}\sqrt{1-t_n}\\ \sqrt{t_n}\,e^{2\pi i j/n}\end{pmatrix}.
    $$
    
    Determine all tuples with $\operatorname{Im}\Delta_n(\Psi)=\tau_n$. Prove that this equality holds if and only if there are a single $2\times 2$ unitary matrix $U$ and phases $\eta_0,\ldots,\eta_{n-1}\in\mathbb C$ with $|\eta_j|=1$ such that $\psi_j=\eta_j Uv_j$ for every $0\le j<n$.

## Source or original work

    Lin Zhang and Bing Xie, A Survey of Bargmann Invariants: Geometric Foundations and Applications, arXiv:2601.01858v2 (2 August 2026). DOI 10.48550/arXiv.2601.01858. §5, p. 26, first paragraph after the proof of Corollary 5.5, beginning “The quantity τₙ predicts the upper bound”, first question.

## Definitions and assumptions

    $n\in\mathbb N$ with $n\ge 3$. The vectors $\psi_0,\ldots,\psi_{n-1}$ are unit vectors in $\mathbb C^2$ with $\psi_j^\dagger\psi_j=1$.
