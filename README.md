# First returns of 23 and 70 under the Lucas–Collatz map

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Four cycles of the Lucas–Collatz map

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A399/A399721.seq

Paper 6b2b8b9a48baa47a9b8b3ee7 / 7 / root

SHA-256: 119f394d399378182e906ad2c3244ce48d1c844d052dfc0749b2a0b8d88907a9

OEIS A399721 revision six, line six, named periodic orbits A399307 and A399308

%N A399721 The map of the "Lucas-Collatz" function: if n is Lucas-odd (A399306), then a(n)=2*n; if n is Lucas-even (A399305), then a(n) is the integer whose minimal Lucas representation (A130310) results from removing the final 0 of A130310(n).
%C A399721 Conjecture: Under repeated iteration of this function, the orbit of every positive integer that is not a multiple of 5 reaches either the cycle 2, 4, 3, 1, 2 or the long cycle of 23 (A399307), and the orbit of every positive multiple of 5 reaches either the cycle 5, 10, 5 or the long cycle of 70 (A399308).
