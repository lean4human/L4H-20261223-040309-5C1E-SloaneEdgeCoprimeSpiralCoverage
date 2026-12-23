# Does Sloane’s square spiral with coprime side neighbours reach every positive integer?

## Original statement

Start at the origin of the square lattice and write $1$. Move one step east, one south, two west, two north, three east, three south, and continue clockwise. Turn right after each run and use each successive positive run length twice. At every new cell write the least positive integer that has not appeared and is coprime to each number in an already filled cell sharing an edge with it. Read the labels in order of placement.

Does every positive integer eventually appear?

## Source or original work

N. J. A. Sloane stated the conjecture in revision three of A257340. In Open Math Agents, perturbedmuffin reduced it to existence and a condition on future neighbours. YevhenDiachenko0 established existence. The neighbour condition remains open in that project.

## Definitions and assumptions

The positive coordinate directions are east and north. Neighbours share a side. Contact at a corner imposes no condition. The centre is term one and has internal index zero.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Does every positive integer occur in the clockwise square spiral with coprime edge neighbours?

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A257/A257340.seq

Paper 6b2b34d85291bc5a93a93387 / 3 / root

SHA-256: 95025a6c9abd754c7718e42b473a26f5a8994a211dc311aacf63d3b1117503f3

OEIS A257340, revision 17, lines five to seven with the orientation shown in lines nine to thirty, coverage of the positive integers

%N A257340 Arrange numbers in a single clockwise spiral so that each number is relatively prime to its four (N,S,E,W) neighbors.
%C A257340 Start with 1; always choose smallest number which has not yet appeared.
%C A257340 It is conjectured that every number appears.
%H A257340 Reinhard Zumkeller, <a href="/A257340/b257340.txt">Table of n, a(n) for n = 1..10000</a>
%e A257340 .     |     -4 | -3 | -2 | -1 |  0 | +1 | +2 | +3 | +4 | +5
%e A257340 .  ---+--------+----+----+----+----+----+----+----+----+----
%e A257340 .     |
%e A257340 .     |   +------------------------------------------------
%e A257340 .  +4 |   | 83   68   75   74   81   70   87   76   85  ...
%e A257340 .  ---+   |    +---------------------------------------+
%e A257340 .  +3 |   | 66 | 49   38   45   44   51   46   53   42 |
%e A257340 .  ---+   |    |    +-----------------------------+    |
%e A257340 .  +2 |   | 79 | 36 | 25   22   21   20   27   26 | 55 |
%e A257340 .  ---+   |    |    |    +-------------------+    |    |
%e A257340 .  +1 |   | 64 | 47 | 18 |  7    8    9   10 | 29 | 48 |
%e A257340 .  ---+   |    |    |    |    +---------+    |    |    |
%e A257340 .   0 |   | 77 | 30 | 23 |  6 |  1    2 | 11 | 24 | 59 |
%e A257340 .  ---+   |    |    |    |    +----o    |    |    |    |
%e A257340 .  -1 |   | 60 | 43 | 16 |  5    4    3 | 13 | 31 | 50 |
%e A257340 .  ---+   |    |    |    +--------------+    |    |    |
%e A257340 .  -2 |   | 73 | 40 | 19   14   15   17   12 | 35 | 57 |
%e A257340 .  ---+   |    |    +------------------------+    |    |
%e A257340 .  -3 |   | 62 | 39   34   33   41   28   37   32 | 61 |
%e A257340 .  ---+   |    +----------------------------------+    |
%e A257340 .  -4 |   | 71   56   69   67   54   65   58   63   52 |
%e A257340 .  ---+   +--------------------------------------------+
