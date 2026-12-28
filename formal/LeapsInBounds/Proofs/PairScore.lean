module

public import LeapsInBounds.Proofs.OneExceptionalPair
import all LeapsInBounds.Proofs.OneExceptionalPair
import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Cast.Order.Basic

/-!
# What one pair penalty can force

A set of marked shifts might consist of the prime positions in one translate.
Subtract one from its count when both positions of a preselected pair are
marked. A corrected count above one then forces a close pair if and only if
every long pair is the preselected one. No analytic estimate is assumed.
-/

open Finset

namespace LeapsInBounds.Proofs.OneExceptionalPair

/-- The threshold before subtracting the penalty for the pair (a,b). -/
public def threshold (a b : ℕ) (t : Finset ℕ) : ℕ :=
  if a ∈ t ∧ b ∈ t then 2 else 1

/-- Every subset beating the threshold contains two distinct sites at distance at most B. -/
public def Sound (s : Finset ℕ) (B a b : ℕ) : Prop :=
  ∀ t ⊆ s, threshold a b t < #t → ∃ x ∈ t, ∃ y ∈ t, x < y ∧ y - x ≤ B

/-- Characterize the one-pair test independently of how the marked subset is chosen. -/
public theorem sound_iff {s : Finset ℕ} {a b B : ℕ} (hab : a < b) :
    Sound s B a b ↔ ∀ x ∈ s, ∀ y ∈ s, B < y - x → x = a ∧ y = b := by
  constructor
  · intro hs x hx y hy hxy
    have hne : x ≠ y := by omega
    have hcard : #({x, y} : Finset ℕ) = 2 := by simp [hne]
    have h : a ∈ ({x, y} : Finset ℕ) ∧ b ∈ ({x, y} : Finset ℕ) := by
      by_contra hn
      have sub : ({x, y} : Finset ℕ) ⊆ s := by
        intro q hq
        simp only [mem_insert, mem_singleton] at hq
        rcases hq with rfl | rfl
        · exact hx
        · exact hy
      obtain ⟨u, hu, v, hv, huv⟩ := hs _ sub (by rw [threshold, ite_eq_right hn, hcard]; decide)
      simp only [mem_insert, mem_singleton] at hu hv
      omega
    simp only [mem_insert, mem_singleton] at h
    omega
  · intro h t ht hcard
    by_contra! hn
    have h₂ : 1 < #t := by unfold threshold at hcard; split at hcard <;> omega
    obtain ⟨x, hx, y, hy, hxy⟩ := one_lt_card.mp h₂
    have pair (u : ℕ) (hu : u ∈ t) (v : ℕ) (hv : v ∈ t) (hlt : u < v) :
        u = a ∧ v = b := h u (ht hu) v (ht hv) (hn u hu v hv hlt)
    have hh : a ∈ t ∧ b ∈ t := by
      rcases lt_or_gt_of_ne hxy with hlt | hlt
      · obtain ⟨rfl, rfl⟩ := pair x hx y hy hlt
        exact ⟨hx, hy⟩
      · obtain ⟨rfl, rfl⟩ := pair y hy x hx hlt
        exact ⟨hy, hx⟩
    have sub : t ⊆ {a, b} := by
      intro z hz
      simp only [mem_insert, mem_singleton]
      rcases lt_trichotomy z a with hza | hza | hza
      · exact Or.inl (pair z hz a hh.1 hza).1
      · exact Or.inl hza
      · exact Or.inr (pair a hh.1 z hz hza).2
    have hle := card_le_card sub
    rw [threshold, ite_eq_left hh] at hcard
    simp [ne_of_lt hab] at hle
    omega

/-- Minimizing the cutoff for this penalty is exactly the extremal problem
solved by the one-exception certificates, including for tuples of unrestricted span. -/
public theorem exists_sound_iff (s : Finset ℕ) (B : ℕ) :
    (∃ a b : ℕ, a < b ∧ Sound s B a b) ↔ AtMostOneLong s B := by
  constructor
  · rintro ⟨a, b, hab, hs⟩ x hx y hy hxy u hu v hv huv
    have h₁ := (sound_iff hab).mp hs x hx y hy hxy
    have h₂ := (sound_iff hab).mp hs u hu v hv huv
    exact ⟨h₁.1.trans h₂.1.symm, h₁.2.trans h₂.2.symm⟩
  · intro h
    by_cases he : ∃ x ∈ s, ∃ y ∈ s, B < y - x
    · obtain ⟨a, ha, b, hb, hlt⟩ := he
      have hab : a < b := by omega
      exact ⟨a, b, hab, (sound_iff hab).mpr fun x hx y hy hxy ↦ h x hx y hy hxy a ha b hb hlt⟩
    · exact ⟨0, 1, by decide, (sound_iff (by decide : 0 < 1)).mpr fun x hx y hy hxy ↦
        (he ⟨x, hx, y, hy, hxy⟩).elim⟩

/-- A weighted average above the penalized threshold suffices. -/
public theorem pair_of_weighted_excess {ι R : Type*}
    [CommSemiring R] [LinearOrder R] [IsStrictOrderedRing R]
    {s : Finset ℕ} {B a b : ℕ}
    (hs : Sound s B a b) (I : Finset ι) (t : ι → Finset ℕ) (w : ι → R)
    (hw : ∀ i ∈ I, 0 ≤ w i)
    (ht : ∀ i ∈ I, t i ⊆ s)
    (h : (∑ i ∈ I, w i * (threshold a b (t i) : R)) < ∑ i ∈ I, w i * (#(t i) : R)) :
    ∃ i ∈ I, ∃ x ∈ t i, ∃ y ∈ t i, x < y ∧ y - x ≤ B := by
  by_contra! hn
  refine h.not_ge (sum_le_sum fun i hi ↦
    mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (le_of_not_gt ?_)) (hw i hi))
  intro hbad
  obtain ⟨x, hx, y, hy, hxy, he⟩ := hs _ (ht i hi) hbad
  exact (hn i hi x hx y hy hxy).not_ge he

end LeapsInBounds.Proofs.OneExceptionalPair
