# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A structural lower bound for the abelian Cayley host order of graph B

## Original statement

    Give a structural proof that the graph $B$ has no induced embedding into a finite abelian Cayley graph of order $16$, $17$, $18$ or $19$. The proof should establish these exclusions independently of the SAT search and the computer-assisted classification of degree-five hosts.
    
    The proof of Theorem 5.1 gives $\eta(B)\geq 16$ without computation. Proposition 4.15 raises the lower bound to $17$ using the degree-five classification. Theorem 4.22 gives an explicit host of order $20$, and Theorem 5.1 establishes $\eta(B)=20$ using checked SAT certificates. A structural exclusion of the four orders completes the requested structural proof of this minimum. The Lean goal states the exclusion of those orders.

## Source or original work

    Rigobert Fokam Souop and Laurent Bitjoka, Degree deficiency, rigidity and a spectral obstruction for induced embeddings into abelian Cayley graphs, arXiv:2611.38617v1 (2026). Section Eight, Problem Two, the structural argument for the graph named B.

## Definitions and assumptions

    Form $B$ from two disjoint copies $J_1,J_2$ of the graph obtained by subdividing one edge of $K_4$. For each $i\in\{1,2\}$, the vertices of $J_i$ are $a_i,b_i,c_i,d_i,s_i$, with edge set
    
    $$E(J_i)=\{a_i b_i,a_i c_i,a_i d_i,b_i c_i,b_i d_i,c_i s_i,d_i s_i\}.$$
    
    Add a new vertex $z$ with exactly two neighbours $s_1$ and $s_2$. A host $\operatorname{Cay}(\Gamma,S)$ uses a finite abelian group $\Gamma$ written additively and a set $S\subseteq\Gamma\setminus\{0\}$ with $S=-S$. An induced embedding is an injection $\lambda\colon V(B)\to\Gamma$ such that, for distinct $u,v\in V(B)$, $uv\in E(B)$ exactly when $\lambda(u)-\lambda(v)\in S$. The host order is $|\Gamma|$ and $\eta(B)$ is the least such order.
