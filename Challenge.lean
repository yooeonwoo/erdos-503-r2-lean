/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Set.Card

@[expose] public section

/-!
# Erdős Problem 503 in ℝ² (Kelly's Theorem on Planar Isosceles Sets, 1947)

A subset $A \subseteq \mathbb{R}^2$ is *isosceles* if $A$ is nonempty and every three distinct
points of $A$ determine an isosceles triangle (at least two of their three pairwise distances are
equal). Kelly (1947) proved that the maximum cardinality of a planar isosceles set is $6$,
attained by the vertices of a regular pentagon together with its center.

This file reproduces `Set.Triplewise`, `IsIsosceles`, `Set.IsIsosceles`, and
`Erdos503.erdos_503.variants.R2` verbatim in namespace and type from
`google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/503.lean`,
`FormalConjecturesForMathlib/Geometry/2d.lean`, and
`FormalConjecturesForMathlib/Data/Set/Triplewise.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- P. Erdős and L. M. Kelly, *Elementary Problems and Solutions: E735*, Amer. Math. Monthly **54**
  (1947), 227–229.
- Z. Kovács, *A note on Erdős's mysterious remark*, arXiv:2412.05190 (2024).
- Erdős Problems, Problem 503, https://www.erdosproblems.com/503.
-/

namespace Set

/-- The ternary relation `r` holds triplewise on the set `s` if `r x y z` for all *distinct*
`x y z ∈ s`. -/
protected def Triplewise {α : Type*} (s : Set α) (r : α → α → α → Prop) : Prop :=
  ∀ ⦃x⦄, x ∈ s → ∀ ⦃y⦄, y ∈ s → ∀ ⦃z⦄, z ∈ s → x ≠ y → y ≠ z → x ≠ z → r x y z

end Set

def IsIsosceles {α : Type*} [Dist α] (p q r : α) : Prop :=
  dist p q = dist q r ∨ dist q r = dist r p ∨ dist r p = dist p q

nonrec def Set.IsIsosceles {α : Type} [Dist α] (A : Set α) :=
  Nonempty A ∧ A.Triplewise (IsIsosceles · · ·)

scoped[EuclideanGeometry] notation "ℝ²" => EuclideanSpace ℝ (Fin 2)

namespace Erdos503

open scoped EuclideanGeometry

/-- When $n = 2$, the largest isosceles subset of $\mathbb{R}^2$ has size $6$ (Kelly, 1947). -/
theorem erdos_503.variants.R2 :
    IsGreatest {(A.ncard) | (A : Set ℝ²) (hA : A.IsIsosceles)} 6 := by
  sorry

end Erdos503
