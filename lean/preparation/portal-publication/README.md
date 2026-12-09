# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Novaes’s conjecture on strong-absorption spectral moments of the time-delay matrix

## Original statement

    Let $Q(\gamma)=(I_M-SS^\dagger)/\gamma$ be the absorbing time-delay matrix in dwell-time units, where $S$ is the scattering matrix at the energy with absorption. Define $P_n(\gamma)=M^{-1}\mathbb E_\gamma[\operatorname{Tr}(Q(\gamma)^n)]$ in the finite-channel random-matrix model specified below. Prove the expansion in Eq. (54) for every fixed positive channel count $M$ and every fixed positive integer $n$ as $\gamma\to+\infty$.
    
    $$
    P_n(\gamma)=
    \frac{1}{\gamma^n}-\frac{n}{\gamma^{n+1}}+\frac{n^2}{\gamma^{n+2}}
    -\frac{(n+1)\bigl[n(5n-2)M^2+n(n+2)\bigr]}{6M^2\gamma^{n+3}}
    +O(\gamma^{-n-4}).
    $$
    
    The constant and threshold in the remainder may depend on $M$ and $n$.

## Source or original work

    Marcel Novaes, Time delay statistics for chaotic cavities with absorption, arXiv:2305.18235v1 (2023). §5, Eq. (54), printed and PDF p. 7.

## Definitions and assumptions

    Use the chaotic-cavity random-matrix model with ideal coupling, uniform absorption and broken time-reversal symmetry ($\beta=2$). The ratio $\gamma=\tau_d/\tau_a$ is positive, where $\tau_d$ is the classical dwell time and $\tau_a$ is the absorption time. Use the joint law in Grabsch’s equations (3)–(4), expressed in dwell-time units with shifted inverse delay rates $x_i$ and integration variables $y_j$. Its density on $x_i\ge 0$ and $0\le y_j\le\gamma$ is proportional to the following weight.
    
    $$
    e^{-M(\sum_i x_i+\sum_j y_j)}\,\Delta(x)^2\Delta(y)^2
    \prod_{i,j=1}^{M}(\gamma+x_i-y_j).
    $$
    
    Here $\Delta(z)=\prod_{i<j}(z_j-z_i)$, and the density is zero off that support. Writing the proper delay times as $q_i=(\gamma+x_i)^{-1}$, the observable inside the expectation is $M^{-1}\sum_i q_i^n$.
