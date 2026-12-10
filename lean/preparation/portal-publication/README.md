# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rank-one Hadamard product variational problem (Zhang–Li, Problem 3)

## Original statement

    Let $n\in\mathbb{N}$, let $G\in\mathbb{C}^{n\times n}$ have rank at most one, and let $N$ be any unitarily invariant norm on the complex $n\times n$ matrices. Write $\mathcal{P}_n$ for the set of permutation matrices of order $n$ and $\circ$ for the Hadamard (entrywise) product. Prove that
    
    $$\min_{W\in\mathrm{GL}_n(\mathbb{C})} N(W\circ G)N(W^{-1}\circ G^{\mathsf T})=\min_{P\in\mathcal{P}_n}N(P\circ G)^2.$$
    
    The minimum on the left must be attained. More precisely, there exists $P_*\in\mathcal{P}_n$ such that $N(P_*\circ G)\le N(P\circ G)$ for every $P\in\mathcal{P}_n$, such that
    
    $$N(P_*\circ G)^2\le N(W\circ G)N(W^{-1}\circ G^{\mathsf T})\quad\text{for all }W\in\mathrm{GL}_n(\mathbb{C}),$$
    
    and such that equality holds at $W=P_*$.

## Source or original work

    Lei-Hong Zhang and Ren-Cang Li, On a Conjecture Related to Eigenvalue Perturbations, arXiv:2609.25552v1, 22 September 2026. DOI 10.48550/arXiv.2609.25552. §1, Problem 3 and (1.2), p. 2, and §5, rank-one nonsingular case, p. 8.

## Definitions and assumptions

    The norm is nonnegative, vanishes exactly on the zero matrix, satisfies the triangle inequality and complex absolute homogeneity, and obeys $N(UXV)=N(X)$ for all unitary matrices $U,V$ and all matrices $X$. Here $G^{\mathsf T}$ denotes the ordinary transpose and $W^{-1}$ the matrix inverse. The paper normalizes its norms to agree with the spectral norm on rank-one matrices. Positive rescaling multiplies both sides of the identity by the same squared factor, so the target permits arbitrary normalization. Rank zero and the empty-size case $n=0$ are included.
