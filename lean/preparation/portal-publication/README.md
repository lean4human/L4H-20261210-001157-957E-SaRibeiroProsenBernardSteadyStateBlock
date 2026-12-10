# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sá–Ribeiro–Prosen–Bernard steady-state block conjecture for real orthogonal symmetries

## Original statement

    Let $L$ be a finite-state continuous-time Markov generator on $\mathbb R^N$, let $U$ be a real orthogonal matrix commuting with $L$, and let $p$ be a stationary probability vector for $L$. For any real eigenvalue $u$ of $U$ whose full eigenspace $E=\ker(U-uI_N)$ contains $p$, take an orthonormal basis of $E$ with column matrix $V\in\mathbb R^{N\times d}$. The matrix of $L|_E$ in this basis is $A=V^{\mathsf T}LV$.
    
    Suppose the block is irreducible in the sense that every complex unitary $X$ with $XA=AX$ is a scalar multiple of $I_d$. Must there exist an invertible $S\in\mathbb C^{d\times d}$ and a real Markov generator $B\in\mathbb R^{d\times d}$ such that $S^{-1}AS=B$? Real matrices in these complex matrix equations are viewed over $\mathbb C$.

## Source or original work

    Lucas Sá, Pedro Ribeiro, Tomaž Prosen and Denis Bernard, Symmetry classes of classical stochastic processes, arXiv:2406.17955v2 (12 March 2025). Journal DOI 10.1007/s10955-025-03423-y. §2, printed pp. 4–5, after Eq. (5). The generator convention is given in §1, p. 3, Eqs. (2)–(4). Appendix A, pp. 23–24, gives a sufficient condition.

## Definitions and assumptions

    A real square matrix $M$ is a Markov generator when $M_{ij}\ge 0$ for $i\ne j$ and $\sum_i M_{ij}=0$ for each column $j$. Stationarity means $p_i\ge 0$ for every $i$, $\sum_i p_i=1$, and $Lp=0$. Commutation $UL=LU$ makes $E$ invariant under $L$, so $LV=VA$.
