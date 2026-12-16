/-
Copyright 2025 The Formal Conjectures Authors.

Adapted for the standalone statement of Erdős #592.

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

public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.SetTheory.Ordinal.Exponential

@[expose] public section

open Cardinal Ordinal

universe u

/--
This proposition asserts the ordinal Ramsey property `α → (β, c)²`.

It states that for any 2-coloring of the complete graph on the ordinal `α`,
one of the following must hold:
* There is a red clique which is order-isomorphic to `β`.
* There is a blue clique of cardinality `c`.
-/
def OrdinalCardinalRamsey (α β : Ordinal.{u}) (c : Cardinal.{u}) : Prop :=
  -- For any 2-coloring of `α`,
  ∀ red blue : SimpleGraph α.ToType, IsCompl red blue →
    -- either there is a red `K_β`
    (∃ s, red.IsClique s ∧ typeLT s = β) ∨
   -- or there is a blue `K_c`.
    ∃ s, blue.IsClique s ∧ #s = c

namespace Erdos592

/--
The admissible exponents. For $β = ω^γ$, expand the Cantor normal form of $γ$
with multiplicity. Zero, one or two terms suffice. In the three-term case,
each term must be $1$ or an epsilon number. The empty sum gives $β = 1$.
-/
def erdos_592.answer : Ordinal.{u} → Prop := fun β ↦
  β = 0 ∨ β = 2 ∨ ∃ γ : Ordinal.{u}, β = ω ^ γ ∧
    (γ = 0 ∨
      (∃ ξ : Ordinal.{u}, γ = ω ^ ξ) ∨
      (∃ ξ η : Ordinal.{u}, η ≤ ξ ∧ γ = ω ^ ξ + ω ^ η) ∨
      (∃ ξ η ζ : Ordinal.{u}, η ≤ ξ ∧ ζ ≤ η ∧ γ = ω ^ ξ + ω ^ η + ω ^ ζ ∧
        (ξ = 0 ∨ ω ^ ξ = ξ) ∧ (η = 0 ∨ ω ^ η = η) ∧ (ζ = 0 ∨ ω ^ ζ = ζ)))

/-- For every countable exponent, the ordinal Ramsey relation for a red copy
of the full order type or a blue triangle holds exactly for the listed exponents. -/
theorem erdos_592 (β : Ordinal.{u}) : β.card ≤ ℵ₀ →
    (OrdinalCardinalRamsey (ω ^ β) (ω ^ β) 3 ↔ erdos_592.answer β) := by
  sorry

end Erdos592
