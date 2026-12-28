module

public import LeapsInBounds.Statements.AdmissibleTuple

/-!
# Independent specifications for the one-pair exception

A distance above the cutoff can occur for at most one unordered pair.
Writing the larger element second prevents counting both orientations.
-/

@[expose] public section

namespace LeapsInBounds.PairSpecification

open Finset AdmissibleTuple

/-- Any two pairs longer than the cutoff must be identical. -/
def Permitted (s : Finset ℕ) (B : ℕ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, B < y - x →
    ∀ u ∈ s, ∀ v ∈ s, B < v - u → x = u ∧ y = v

/-- The minimum possible second largest pairwise distance. -/
def Minimum (k b : ℕ) : Prop :=
  IsLeast {B : ℕ | ∃ s : Finset ℕ, #s = k ∧ IsAdmissible s ∧ Permitted s B} b

/-- An ordinary diameter constraint on every witness with this cutoff. -/
def ForcedSpan (k b d : ℕ) : Prop :=
  ∀ {s : Finset ℕ}, #s = k → IsAdmissible s → Permitted s b →
    ∃ a ∈ s, ∃ z ∈ s, d ≤ z - a

end LeapsInBounds.PairSpecification
