# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First returns of 23 and 70 under the Lucas–Collatz map

## Original statement

    Let $L_0=2$, $L_1=1$ and $L_{i+2}=L_{i+1}+L_i$. Write a positive integer $n$ as a sum of Lucas numbers by repeatedly subtracting the largest Lucas number at most the remainder. Its word $w(n)$ has a one in each chosen position $i$, counted from zero at the right, and zeros elsewhere, with no leading zeros. Thus $w(1)=10$ and $w(2)=1$.
    
    If $w(n)$ ends in zero and deleting that last zero gives the greedy word $w(m)$ of a positive integer $m$, put $F(n)=m$. In every other case put $F(n)=2n$.
    
    Let $F^j$ denote $j$ iterations of $F$, with $F^0(x)=x$. Verify the exact periods of the two long cycles.
    
    The least positive $j$ with $F^j(23)=23$ is $132$.
    
    The least positive $j$ with $F^j(70)=70$ is $122$.

## Source or original work

    Geoffrey Caveney names both cycles in OEIS A399721 and gives the periods and full orbit tables in A399307 and A399308. The greedy convention is Casey Mongoven’s A130310.

## Definitions and assumptions

    The word uses Lucas weights. A final zero may be removed only when the shortened word is itself the greedy representation of its value.
