import Mathlib

open scoped Pointwise

/-- Problem 4.1. The subgroup count and its inner-conjugacy orbit count
are compared by integer cross-multiplication. -/
def wishpool_target_prop : Prop :=
  ∀ a b : ℤ, 1 ≤ a → a < b →
    ∃ (G : Type) (groupG : Group G),
      letI : Group G := groupG
      Finite G ∧
        b * (Nat.card (Quotient (MulAction.orbitRel (ConjAct G) (Subgroup G))) : ℤ) =
          a * (Nat.card (Subgroup G) : ℤ)
