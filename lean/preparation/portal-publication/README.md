# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Monkman–Sirker conjecture on evenly split endpoints for minimum configurational entropy

## Original statement

    For $c=(c_1,\ldots,c_\Delta)\in[a,b]^\Delta$, let $p_k(c)$ be the probability of $k$ successes in independent Bernoulli trials with success probabilities $c_i$. Thus
    $$
    p_k(c)=\sum_{\substack{I\subseteq\{1,\ldots,\Delta\}\\ |I|=k}}
    \prod_{i\in I}c_i\prod_{i\notin I}(1-c_i),
    \qquad 0\le k\le\Delta,
    $$
    where both products use indices in $\{1,\ldots,\Delta\}$. With natural logarithms and $0\log 0=0$, set
    $$
    h(t)=-t\log t-(1-t)\log(1-t),\qquad
    S_c(c)=\sum_{i=1}^{\Delta}h(c_i)+\sum_{k=0}^{\Delta}p_k(c)\log p_k(c).
    $$
    
    Prove the conjectured global minimum. For either $j=\lfloor\Delta/2\rfloor$ or $j=\lceil\Delta/2\rceil$, let $c^{(j)}$ have $j$ coordinates equal to $a$ and $\Delta-j$ coordinates equal to $b$. Show that $c^{(j)}$ is feasible and
    $$
    S_c(c^{(j)})\le S_c(c)\qquad\text{for every }c\in[a,b]^\Delta.
    $$
    Thus the conjectured minimum is the entropy of the equally split endpoint configuration when $\Delta$ is even, and of either endpoint configuration with counts differing by one when $\Delta$ is odd.

## Source or original work

    Kyle Monkman and Jesko Sirker. Symmetry-Resolved Entanglement: General considerations, calculation from correlation functions, and bounds for symmetry-protected topological phases. First arXiv version, 2023. Section Four, subsection Two, part Two, Method One. The conjecture appears on page fourteen. The interval and the free variation of the protected sum are discussed on pages twelve and thirteen, including Equation Thirty-Five.

## Definitions and assumptions

    Let $m_1\ge 2$ be an integer and $\Delta\ge 0$ an integer. Set $a=1/m_1$ and $b=1-1/m_1$. In the paper's Method One, $m_1$ is the reciprocal of the fraction for the symmetry-respecting cut and $\Delta$ counts the protected eigenvalues. Assume, as in that method, that the unprotected eigenvalues can accommodate the prescribed average total particle number while the protected sum varies freely. The optimization concerns the protected contribution $S_c(c)$ over the full box $[a,b]^\Delta$. The half cut $m_1=2$ gives a singleton interval.
