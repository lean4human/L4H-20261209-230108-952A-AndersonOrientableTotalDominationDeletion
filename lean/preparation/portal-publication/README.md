# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anderson et al.’s Conjecture 2.7 on Vertex Deletion and Upper Orientable Total Domination

## Original statement

    An orientation $D$ of a graph directs each edge in exactly one of its two possible directions. It is valid if each vertex has in-degree at least one. A total dominating set of $D$ is a set $S\subseteq V(D)$ such that every vertex of $D$, including every vertex in $S$, has an in-neighbor in $S$. Write $\gamma_t(D)$ for the minimum cardinality of a total dominating set. For a finite connected graph $H$ containing a cycle, let $\mathrm{DOM}_t(H)$ denote the maximum of $\gamma_t(D)$ over all valid orientations $D$ of $H$.
    
    The conjecture asserts that for every finite simple graph $G$ and every vertex $v\in V(G)$ such that both $G$ and its induced deletion $G-v$ are connected and contain a cycle, the following inequality holds.
    
    $$
    \mathrm{DOM}_t(G)\le \mathrm{DOM}_t(G-v)+1.
    $$

## Source or original work

    Sarah E. Anderson, Tanja Dravec, Daniel Johnston, and Kirsti Kuenzel, Orientable total domination in graphs, arXiv:2311.16307v1 (2023), DOI 10.48550/arXiv.2311.16307. §2, Conjecture 2.7, printed p. 7 and PDF p. 7. The definitions are in §1.1, pp. 3–4.

## Definitions and assumptions

    $G$ is a finite simple undirected graph, $v\in V(G)$, and $G-v$ is the subgraph induced by $V(G)\setminus\{v\}$. Both $G$ and $G-v$ are connected and contain a cycle.
