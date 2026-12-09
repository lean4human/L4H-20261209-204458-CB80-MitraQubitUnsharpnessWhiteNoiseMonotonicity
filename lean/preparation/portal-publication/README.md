# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mitra’s Conjecture 1 on white-noise monotonicity of qubit unsharpness

## Original statement

    Is Mitra’s Conjecture 1 true? It asserts that every finite-outcome qubit POVM $A$ satisfies both inequalities
    
    $$
    \Sigma_1^A\ge\Sigma_2^A,\qquad
    \Sigma_1^{\prime A}\ge\Sigma_2^{\prime A},
    $$
    
    and that for every $\lambda\in[0,1]$ both measures satisfy
    
    $$
    E(A^\lambda)\ge E(A),\qquad E'(A^\lambda)\ge E'(A).
    $$

## Source or original work

    Arindam Mitra, Quantifying unsharpness of observables in an outcome-independent way, Int. J. Theor. Phys. 61, 236 (2022), DOI 10.1007/s10773-022-05219-2. Fixed text arXiv:2201.02578v3. See § IV.B, Conjecture 1, printed p. 11 (PDF p. 11).

## Definitions and assumptions

    Let $A=(A_i)_{i=1}^n$ be a qubit POVM with any integer $n\ge 1$. Each effect $A_i\in M_2(\mathbb{C})$ is positive semidefinite, and $\sum_{i=1}^n A_i=I$, where $I$ is the identity on $\mathbb{C}^2$. Use the operator norm $\|\cdot\|$ induced by the Euclidean norm on $\mathbb{C}^2$. Define
    
    $$
    X^A=\sum_{i=1}^n\|A_i\|A_i,\qquad
    s_A=\frac{1}{n}\sum_{i=1}^n\|A_i\|.
    $$
    
    Let $x_{\min}^A$ be the lowest eigenvalue of $X^A$. Define the four quantities from Theorems 3 and 4 by
    
    $$
    \begin{aligned}
    \Sigma_1^A &= x_{\min}^A-\frac{1}{n}, &
    \Sigma_2^A &= s_A-x_{\min}^A,\\
    \Sigma_1^{\prime A} &= \frac{\operatorname{Tr}(X^A)}{2}-\frac{1}{n}, &
    \Sigma_2^{\prime A} &= s_A-\frac{\operatorname{Tr}(X^A)}{2}.
    \end{aligned}
    $$
    
    The instrument-independent measures are
    
    $$
    E(A)=\|I-X^A\|,\qquad
    E'(A)=\operatorname{Tr}\!\left[\frac{I}{2}(I-X^A)\right].
    $$
    
    For $\lambda\in[0,1]$, adding uniform white noise gives the POVM $A^\lambda$ with effects
    
    $$
    A_i^\lambda=\lambda A_i+(1-\lambda)\frac{I}{n}
    \qquad (1\le i\le n).
    $$
