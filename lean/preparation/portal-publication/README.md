# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Khaefi–Seiedali’s problem on regular subgroups in generalized Cayley graphs

## Original statement

    Which additional conditions are needed for the characterization in Theorem 4.7 to remain valid when $\omega_\alpha(G)$ is a subgroup? The Lean target asserts that the stated assumptions suffice for the following equivalence, for every pair of nonnegative integers $a,b$.
    
    The subgroup $H$ is an $(a,b)$-regular set in $\mathrm{GC}(G,S,\alpha)$ for some admissible $S$ if and only if all four conditions hold.
    
    1. $a\le |H\setminus\omega_\alpha(G)|$.
    2. $b\le L(H)$.
    3. Either $a$ is even or $H\cap\Omega_\alpha(G)\ne\varnothing$.
    4. Either $b$ is even or $H$ is a subgroup perfect code of $(G,\alpha)$.
    
    Every vertex of $H$ has exactly $a$ neighbors in $H$ and every vertex outside $H$ has exactly $b$ neighbors in $H$ in an $(a,b)$-regular set. A subgroup perfect code means that $H$ is a $(0,1)$-regular set for some admissible connection set, with the same $G$ and $\alpha$.
    
    Definition 4.4 gives $L(H)=|H|$ when $\omega_\alpha(G)\subseteq H$ and $L(H)=|H\setminus\omega_\alpha(G)|$ otherwise. By Lemma 4.1, this is $\min_{x\notin H}|Hx\setminus\omega_\alpha(G)|$, where $Hx=\{hx:h\in H\}$. Lean expresses condition 2 as the bound on every exterior right coset.

## Source or original work

    Yasamin Khaefi and Fateme Sadat Seiedali, On subgroup perfect codes and regular sets in generalized Cayley graphs, arXiv:2611.00893v1 (2026). DOI 10.48550/arXiv.2611.00893.

## Definitions and assumptions

    Let $G$ be a finite group and $\alpha$ an automorphism with $\alpha^2=\mathrm{id}$. Let $H<G$ be a proper subgroup with $\alpha(H)=H$. Define
    $$
    \omega_\alpha(G)=\{\alpha(g^{-1})g:g\in G\},\qquad
    \Omega_\alpha(G)=\{g\in G:\alpha(g)=g^{-1}\}\setminus\omega_\alpha(G).
    $$
    Assume that $\omega_\alpha(G)$ is a subgroup of $G$. A set $S\subseteq G$ is admissible if $S\cap\omega_\alpha(G)=\varnothing$ and $\alpha(S)=S^{-1}$. The graph $\mathrm{GC}(G,S,\alpha)$ has vertex set $G$, with distinct $g,h$ adjacent exactly when $\alpha(g^{-1})h\in S$.
