# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonexistence of an absolutely maximally entangled state of four qubits

## Original statement

    No normalized pure state of four qubits has all six two-qubit reduced density matrices equal to $I_4/4$.

## Source or original work

    A. Higuchi and A. Sudbery, “How entangled can two couples get?”, Physics Letters A 273 (2000), DOI 10.1016/S0375-9601(00)00480-1. arXiv quant-ph/0005013v2, 15 July 2000. Section one, page three, asks the existence question after equation 1.7. Section two answers it in Theorem 1 and proves the theorem on pages three and four.

## Definitions and assumptions

    Let $A,B,C,D$ be four labelled qubits and let $\lvert\psi\rangle$ range over all unit vectors in $(\mathbb C^2)^{\otimes 4}$. For each pair $XY$ among $AB,AC,AD,BC,BD,CD$, let $ZW$ denote its complementary pair and define the reduced density matrix by
    
    $$
    \rho_{XY}=\operatorname{Tr}_{ZW}\!\bigl(\lvert\psi\rangle\langle\psi\rvert\bigr).
    $$
    
    Here $I_4$ is the identity on the four-dimensional two-qubit space. The reduction has trace one, so being a multiple of the identity is equivalent to being $I_4/4$.
