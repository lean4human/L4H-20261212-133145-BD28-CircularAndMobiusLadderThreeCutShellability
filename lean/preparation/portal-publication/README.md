# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shellability of three-cut complexes of circular and Möbius ladders

## Original statement

    For every integer $n\ge 5$ and both choices $t\in\{0,1\}$, is the three-cut complex $\Delta_3(G_n^t)$ shellable?
    
    The facets of $\Delta_3(G_n^t)$ are the sets $V\setminus T$ where $|T|=3$ and the induced subgraph $G_n^t[T]$ is disconnected. Every facet has $2n-3$ vertices. A shelling is a nonempty order $F_1,\ldots,F_m$ of all facets, each appearing once, such that for every $i<j$ there exist $\ell<j$ and $w\in F_j\setminus F_i$ with
    $$
    F_j\setminus F_\ell=\{w\}.
    $$
    This condition says that each intersection with an earlier facet lies in a codimension-one face shared with an earlier facet.

## Source or original work

    Anshu Agarwal, Biplab Basak, Utkarsh Dubey, and Debolina Ghosh. Preprint on the cut complexes of circular and Möbius ladders. First arXiv version, 2026. Question Nine dot Three in the subsection on shellability, restricted to cut sets of size three.

## Definitions and assumptions

    The vertices of $G_n^t$ form the set $V=\{0,\ldots,n-1\}\times\{0,1\}$. Its undirected edges are the rungs $\{(i,0),(i,1)\}$ in every column, the rails $\{(i,\varepsilon),(i+1,\varepsilon)\}$ for $0\le i<n-1$ and $\varepsilon\in\{0,1\}$, and the seam edges $\{(n-1,\varepsilon),(0,(\varepsilon+t)\bmod 2)\}$ for $\varepsilon\in\{0,1\}$. The seam $t=0$ gives the circular ladder $CL_n$ and $t=1$ gives the Möbius ladder $M_{2n}$. Each seam is allowed at every $n\ge 5$.
