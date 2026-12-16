module

public import Ordinal592.Ramsey
import Ordinal592.CambiarUniverso
import Ordinal592.UCompleto

@[expose] public section

open Cardinal Ordinal

universe u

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
  intro h
  have cover : Particion592.Modelos.Perfiles 15 :=
    Particion592.Nucleo.Superior.cubre_todas
  exact Particion592.Universos.de_potencia cover (by decide) h

end Erdos592
