module

public import LeapsInBounds.Statements.AdmissibleTuple
public import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.ZMod.Basic

/-!
# Certificates for narrow admissible tuples

A single translation `a` encodes a missed residue for every prime up to `k`.
The test is that the product of the translated coordinates has an inverse
modulo `m`, where `k! ∣ m ^ 64`. The exponent keeps the modulus small while
still covering every relevant prime. The coordinates are packed from least
to most significant in base 65536. All arithmetic is checked by the kernel.
-/

open Finset LeapsInBounds.AdmissibleTuple

@[expose] public section

namespace NarrowTuples

/-- The packed word lists exactly `k` increasing sites inside the given interval. -/
def ordered : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, _, _ => true
  | n + 1, w, lo, d =>
    decide (lo ≤ w % 65536) && decide (w % 65536 ≤ d) &&
      ordered n (w >>> 16) (w % 65536 + 1) d

/-- Product of the translated sites, reduced after every multiplication. -/
def residue (a m : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 1
  | n + 1, w => ((a + w % 65536) * residue a m n (w >>> 16)) % m

/-- A packed tuple passes all three arithmetical checks. -/
def valid (k d w a m b : ℕ) : Bool :=
  ordered k w 0 d && (m ^ 64 % k.factorial == 0) && (residue a m k w * b % m == 1)

private theorem unpack (a m d : ℕ) {n w lo : ℕ} (h : ordered n w lo d = true) :
    ∃ s : Finset ℕ, #s = n ∧ (∀ x ∈ s, lo ≤ x ∧ x ≤ d) ∧
      ∀ x ∈ s, ∀ p : ℕ, p ∣ m → p ∣ a + x → p ∣ residue a m n w := by
  induction n generalizing w lo with
  | zero => exact ⟨∅, rfl, by simp, by simp⟩
  | succ n ih =>
    simp only [ordered, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨h₁, h₂⟩, ht⟩ := h
    obtain ⟨s, hs, hb, hd⟩ := ih ht
    have hn : w % 65536 ∉ s := fun hm ↦ Nat.not_succ_le_self _ (hb _ hm).1
    refine ⟨insert (w % 65536) s, by rw [card_insert_of_notMem hn, hs], ?_, ?_⟩
    · intro x hx
      rcases mem_insert.mp hx with rfl | hx
      · exact ⟨h₁, h₂⟩
      · exact ⟨h₁.trans (Nat.le_of_succ_le (hb x hx).1), (hb x hx).2⟩
    · intro x hx p hp he
      rw [residue, Nat.dvd_mod_iff hp]
      rcases mem_insert.mp hx with rfl | hx
      · exact dvd_mul_of_dvd_left he _
      · exact dvd_mul_of_dvd_right (hd x hx p hp he) _

/-- A successful certificate proves the database's upper-bound statement. -/
theorem certify (k d w a m b : ℕ) (h : valid k d w a m b = true) :
    UpperBound k d := by
  simp only [valid, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨hs, hm⟩, hinv⟩ := h
  obtain ⟨s, hk, hb, hd⟩ := unpack a m d hs
  refine ⟨s, hk, ?_, fun x hx ↦ (hb x hx).2⟩
  intro p hp
  by_cases hl : p ≤ k
  · have hp' : p ∣ m := hp.dvd_of_dvd_pow
      ((Nat.dvd_factorial hp.pos hl).trans (Nat.dvd_of_mod_eq_zero hm))
    refine ⟨-(a : ZMod p), fun x hx he ↦ ?_⟩
    have ha : p ∣ a + x := (ZMod.natCast_eq_zero_iff _ _).mp (by
      rw [Nat.cast_add, he, add_neg_cancel])
    have ht := (Nat.dvd_mod_iff hp').mpr (dvd_mul_of_dvd_left (hd x hx p hp' ha) b)
    rw [hinv] at ht
    exact hp.not_dvd_one ht
  · let : NeZero p := ⟨hp.ne_zero⟩
    have hc : #(s.image fun x : ℕ ↦ (x : ZMod p)) < #(univ : Finset (ZMod p)) := by
      rw [card_univ, ZMod.card]
      exact card_image_le.trans_lt (by rw [hk]; exact Nat.lt_of_not_ge hl)
    obtain ⟨r, _, hr⟩ := exists_mem_notMem_of_card_lt_card hc
    exact ⟨r, fun x hx he ↦ hr (mem_image.mpr ⟨x, hx, he⟩)⟩

end NarrowTuples
