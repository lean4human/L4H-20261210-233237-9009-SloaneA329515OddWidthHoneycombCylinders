# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sloane’s generating-function conjecture for odd-width honeycomb cylinders

## Original statement

    Write the vertices of the planar honeycomb graph as $A(i,j)$ and $B(i,j)$ for $i,j\in\mathbb Z$. The neighbors of $A(i,j)$ are $B(i,j)$, $B(i-1,j)$, and $B(i,j-1)$.
    
    For each integer $n\ge 0$, roll up a strip of width $2n+1$ hexagons cut perpendicular to the grid lines. The half-hexagon offset at the seam is modeled by identifying vertices under all integer powers of the translation $(i,j)\mapsto(i+n+1,j+n)$, preserving the labels $A$ and $B$. Two distinct classes are adjacent when some representatives are adjacent in the plane. For each integer $m\ge 0$, let $c_n(m)$ count the quotient vertices at shortest-path distance exactly $m$ from the class of $A(0,0)$.
    
    Prove Sloane’s conjecture for the ordinary generating function of every row.
    
    $$
    G_n(x)=\sum_{m\ge 0}c_n(m)x^m
    =\frac{1}{1-x}\left(1+2x+\frac{3x^2(1-x^{2n-1})}{1-x}-(n-2)x^{2n+1}-nx^{2n+2}\right).
    $$

## Source or original work

    N. J. A. Sloane, The On-Line Encyclopedia of Integer Sequences, A329515 (2019). The opening of FORMULA poses the conjecture. NAME and the first two paragraphs of COMMENTS specify the strip and seam.

## Definitions and assumptions

    Work with formal power series over $\mathbb Z$. At $n=0$, combine $x^2(1-x^{2n-1})$ as $x^2-x^{2n+1}$ before expansion. This gives $G_0(x)=(1+x)/(1-x)$. Since $1-x$ is a unit, Lean uses the equivalent identity obtained by multiplying by $(1-x)^2$. The coefficient $n-2$ is formed in $\mathbb Z$.
