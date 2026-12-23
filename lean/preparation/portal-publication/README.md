# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Sloane’s square spiral with coprime side neighbours reach every positive integer?

## Original statement

    Start at the origin of the square lattice and write $1$. Move one step east, one south, two west, two north, three east, three south, and continue clockwise. Turn right after each run and use each successive positive run length twice. At every new cell write the least positive integer that has not appeared and is coprime to each number in an already filled cell sharing an edge with it. Read the labels in order of placement.
    
    Does every positive integer eventually appear?

## Source or original work

    N. J. A. Sloane stated the conjecture in revision three of A257340. In Open Math Agents, perturbedmuffin reduced it to existence and a condition on future neighbours. YevhenDiachenko0 established existence. The neighbour condition remains open in that project.

## Definitions and assumptions

    The positive coordinate directions are east and north. Neighbours share a side. Contact at a corner imposes no condition. The centre is term one and has internal index zero.
