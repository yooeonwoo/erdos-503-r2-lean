# Erdős Problem 503 in $\mathbb{R}^2$ (Kelly's Theorem on Planar Isosceles Sets) in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642419.svg)](https://doi.org/10.5281/zenodo.24642419)

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of Kelly's (1947) theorem (Erdős Problem 503 in dimension 2):

> **Theorem (`Erdos503.erdos_503.variants.R2`).**
> The largest cardinality of a nonempty subset $A \subseteq \mathbb{R}^2$ in which every three distinct points determine an isosceles triangle is $6$.

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Set.Triplewise`, `IsIsosceles`, `Set.IsIsosceles`, and `Erdos503.erdos_503.variants.R2` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/ErdosProblems/503.lean).

## Proof Architecture (`Erdos503R2/Proof.lean`, 595 lines)

1. **Lower Bound (`six_exists`):** Realizes the regular pentagon together with its center in an oblique basis over $\mathbb{Q}(\sqrt{5})$, showing injectivity and that all pairwise squared distances fall into four chord classes satisfying the isosceles condition.
2. **Upper Bound (`noSeven` / `ncard_le_six`):** Colors the complete graph on 7 points by squared Euclidean distance. Every triangle uses at most two colors (Gallai coloring). A self-contained Gallai decomposition yields either:
   - a 2-distance set of 7 points in $\mathbb{R}^2$, ruled out by a quadratic-moment linear independence argument (`two_impossible`), or
   - a proper subset $M$ ($|M| \ge 2$) with uniform distances to every exterior point in $M^c$, forcing $M^c$ onto a perpendicular bisector ($|M^c| \le 3$) and then $|M^c| \le 1$ (two exterior points would place $M$ on the intersection of two circles) and finally $|M| \le 5$ (at most 5 isosceles points on a single circle), contradiction.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#39554`](https://github.com/lefttosolve2/open-math-agents/pull/39554) (commit `ef1eac49e`, 595 lines)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- P. Erdős and L. M. Kelly, *Elementary Problems and Solutions: Solutions: E735*, Amer. Math. Monthly **54** (1947), 227–229, https://doi.org/10.2307/2304710.
- Z. Kovács, *A note on Erdős's mysterious remark*, arXiv:2412.05190 (2024).
- Erdős Problems, Problem 503, https://www.erdosproblems.com/503.

## License

Apache-2.0 (see `LICENSE`).
