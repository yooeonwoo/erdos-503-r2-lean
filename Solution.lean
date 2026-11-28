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

public import Erdos503R2

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of `Erdos503.erdos_503.variants.R2` matching
`Challenge.lean` verbatim and using only the three standard Lean axioms (`propext`, `Quot.sound`,
`Classical.choice`).
-/

namespace Erdos503

open scoped EuclideanGeometry

theorem erdos_503.variants.R2 :
    IsGreatest {(A.ncard) | (A : Set ℝ²) (hA : A.IsIsosceles)} 6 :=
  Erdos503R2.erdos_503_R2_proved

end Erdos503
