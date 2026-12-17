# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    High-Probability Bound on the Remaining Edge Count in Random Triangle Removal

## Original statement

    Does $f(n)\ll n^{3/2}$ hold asymptotically almost surely? In other words, is there a fixed constant $C>0$ such that
    
    $$\lim_{n\to\infty}\mathbb{P}\bigl(f(n)\le C\,n^{3/2}\bigr)=1\,?$$

## Source or original work

    Thomas F. Bloom, Erdős Problems 1155, problem statement, second quantitative question, the final clause beginning “and that” and ending “almost surely?”. Historical references are Bollobás (1998), p. 231, and Some of Paul's favorite problems (1999), Problem 3.61.

## Definitions and assumptions

    Start from the complete graph $K_n$ on $n$ vertices. If the current graph $G$ contains $\tau(G)>0$ triangles, choose one triangle. Given the process so far, each of the $\tau(G)$ triangles has probability $1/\tau(G)$ of being chosen. Delete all three of its edges. Stop at the first triangle-free graph. Let $f(n)$ be its number of edges.
