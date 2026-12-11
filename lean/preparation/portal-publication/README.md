# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the relative dimension of interval orders uniformly bounded?

## Original statement

    Does there exist a nonnegative real constant $C$ such that $\operatorname{rdim}(P)\le C$ for every finite interval order $P$? The same $C$ must work for all cardinalities and all interval orders.

## Source or original work

    Dürrschnabel, Hodor, Micek, Stumme, and Trotter, Relative Dimension of Posets, arXiv preprint, version one, September 2026. Section Four, Question One, page nine.

## Definitions and assumptions

    A finite poset $P$ is an interval order if there are real endpoints $a_x<b_x$ for each $x\in P$ such that the closed intervals $[a_x,b_x]$ represent its order by
    $$
    x\le_P y\quad\Longleftrightarrow\quad x=y\ \text{or}\ b_x<a_y.
    $$
    The strict endpoint comparison represents strict precedence between distinct elements. Equality supplies the diagonal.
    
    A partial linear extension $M$ is a linear extension of the subposet induced by its domain. A finite set $\mathcal L$ of partial linear extensions is a local realizer of $P$ if each pair $x,y\in P$, including $x=y$, belongs to the domain of some member and
    $$
    x\le_P y\quad\Longleftrightarrow\quad
    x\le_M y\ \text{for every }M\in\mathcal L\text{ whose domain contains both }x\text{ and }y.
    $$
    For nonempty $P$, the relative dimension is the minimum of $\frac{\sum_{M\in\mathcal L}|M|}{|P|}$ over local realizers, where $|M|$ is the cardinality of the domain of $M$. The empty poset has relative dimension zero.
