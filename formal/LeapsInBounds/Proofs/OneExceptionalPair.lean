module

public import LeapsInBounds.Statements.AdmissibleTuple
import all LeapsInBounds.Proofs.AdmissibleTuple50
import LeapsInBounds.Proofs.AdmissibleTupleSmall
import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.ZMod.Basic

/-!
# Admissible tuples with one exceptional pair

Minimize the second largest pairwise distance, over all admissible k-tuples.
The exceptional pair can be chosen freely, and the tuple need not minimize
the ordinary diameter. For example, at k = 25 a witness has diameter 112
even though the ordinary minimum is 110.

If the unique long pair has distance d, translate it to {0,d}. Every other
point lies between d - B and B, where B is the allowed distance. Thus
H(k) ≤ d and d + H(k-2) ≤ 2B. Search those few masks with the residue
class elimination from Luca Franco's proof of H(50).
-/

open Finset LeapsInBounds.AdmissibleTuple LeapsInBounds.Proofs.AdmissibleTuple50

namespace LeapsInBounds.Proofs.OneExceptionalPair

/-- There is at most one pair, ordered from smaller to larger, at distance above B. -/
public def AtMostOneLong (s : Finset ℕ) (B : ℕ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, B < y - x →
    ∀ u ∈ s, ∀ v ∈ s, B < v - u → x = u ∧ y = v

/-- The allowed length after a single pair is exempted. -/
public def Feasible (k B : ℕ) : Prop :=
  ∃ s : Finset ℕ, #s = k ∧ IsAdmissible s ∧ AtMostOneLong s B

private def possible (B d : ℕ) : ℕ :=
  2 ^ 0 ||| 2 ^ d ||| ((2 ^ (B + 1) - 1) ^^^ (2 ^ (d - B) - 1))

private theorem marked {B d x : ℕ}
    (h : x = 0 ∨ x = d ∨ (d - B ≤ x ∧ x ≤ B)) :
    (possible B d).testBit x = true := by
  rw [possible, Nat.testBit_or, Nat.testBit_or, Nat.testBit_two_pow, Nat.testBit_two_pow,
    Bool.or_eq_true, Bool.or_eq_true]
  rcases h with rfl | rfl | ⟨hx,hy⟩
  · exact Or.inl (Or.inl (by simp))
  · exact Or.inl (Or.inr (by simp))
  · right
    rw [Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_two_pow_sub_one,
      decide_eq_true (Nat.lt_succ_of_le hy), decide_eq_false (not_lt.mpr hx)]
    rfl

/-- A translate containing zero avoids one of the nonzero classes in every row. -/
private theorem misses {s : Finset ℕ} (ha : IsAdmissible s) (hz : 0 ∈ s) :
    ∀ row ∈ mkTable 251, ∃ m ∈ row, ∀ x ∈ s, m.testBit x = false := by
  intro row hrow
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hrow
  have h := primes_prime p hp
  obtain ⟨r, hr⟩ := ha p h
  obtain ⟨n, rfl⟩ : ∃ n, p = n + 1 := ⟨p - 1, by have := h.two_le; omega⟩
  let c := (show Fin (n + 1) from r).val
  have hc : c < n + 1 := (show Fin (n + 1) from r).isLt
  have hn : ∀ x ∈ s, x % (n + 1) ≠ c := fun x hx ↦ mod_ne_of_natCast_ne (hr x hx)
  have h0 := hn 0 hz
  rw [Nat.zero_mod] at h0
  refine ⟨classMask (n + 1) c 251, List.mem_map.mpr
    ⟨c - 1, List.mem_range.mpr (by omega), ?_⟩, ?_⟩
  · rw [Nat.sub_add_cancel (by omega)]
  · intro x hx
    by_contra hb
    exact hn x hx (classMask_testBit (n + 1) c 251 x (by simpa using hb))

private def impossible (k D I B : ℕ) : Bool :=
  (List.range (2 * B + 1 - (D + I))).all fun i ↦
    !(search k 18 (mkTable 251) (possible B (D + i)))

/-- Remove both endpoints of the tuple, then use the ordinary diameter lower
bound on the remaining k - 2 points. This also controls arbitrarily wide tuples. -/
private theorem localize {k D I B : ℕ} (hD : LowerBound k D)
    (hI : LowerBound (k - 2) I) (hi : 0 < I)
    (hBD : B < D) (hm : 2 * B ≤ 250 + I)
    {s : Finset ℕ} (hs : #s = k) (ha : IsAdmissible s) (hlong : AtMostOneLong s B) :
    ∃ d, D ≤ d ∧ d + I ≤ 2 * B ∧ (∃ a ∈ s, ∃ z ∈ s, z - a = d) ∧
      search k 18 (mkTable 251) (possible B d) = true := by
  obtain ⟨u, hu, v, hv, huv⟩ := hD s hs ha
  have hn : s.Nonempty := ⟨u, hu⟩
  let a := s.min' hn
  let z := s.max' hn
  have ha0 : a ∈ s := min'_mem _ hn
  have hz : z ∈ s := max'_mem _ hn
  have hmin : ∀ x ∈ s, a ≤ x := fun x hx ↦ min'_le _ _ hx
  have hmax : ∀ x ∈ s, x ≤ z := fun x hx ↦ le_max' _ _ hx
  let d := z - a
  have hd : D ≤ d := by have := hmin u hu; have := hmax v hv; unfold d; omega
  have hpair := hlong a ha0 z hz (hBD.trans_le hd)
  have hmiddle (x : ℕ) (hx : x ∈ s) (hx0 : x ≠ a) (hxz : x ≠ z) :
      z - x ≤ B ∧ x - a ≤ B := by
    constructor
    · by_contra! hh
      exact hx0 (hpair x hx z hz hh).1.symm
    · by_contra! hh
      exact hxz (hpair a ha0 x hx hh).2.symm
  have hsum : d + I ≤ 2 * B := by
    let w := (s.erase a).erase z
    have hw : #w = k - 2 := by
      have hza : z ≠ a := by unfold d at hd; omega
      rw [show w = (s.erase a).erase z from rfl, card_erase_of_mem
        (mem_erase.mpr ⟨hza, hz⟩), card_erase_of_mem ha0, hs]
      omega
    have hsub : w ⊆ s := (erase_subset _ _).trans (erase_subset _ _)
    have hw' : IsAdmissible w := by
      intro p hp
      obtain ⟨r, hr⟩ := ha p hp
      exact ⟨r, fun x hx ↦ hr x (hsub hx)⟩
    obtain ⟨x, hx, y, hy, hxy⟩ := hI w hw hw'
    have hh : ∀ b ∈ w, z - b ≤ B ∧ b - a ≤ B := by
      intro b hb
      obtain ⟨hbz, hb'⟩ := mem_erase.mp hb
      obtain ⟨hba, hb⟩ := mem_erase.mp hb'
      exact hmiddle b hb hba hbz
    have hx' := (hh x hx).1
    have hy' := (hh y hy).2
    unfold d
    omega
  let t := s.image (· - a)
  have ht : IsAdmissible t := by
    intro p hp
    obtain ⟨r, hr⟩ := ha p hp
    refine ⟨r - a, fun y hy he ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    rw [Nat.cast_sub (hmin x hx)] at he
    exact hr x hx (sub_left_inj.mp he)
  have h0 : 0 ∈ t := mem_image.mpr ⟨a, ha0, Nat.sub_self _⟩
  have hk : k ≤ #t := by
    change k ≤ #(s.image (· - a))
    rw [card_image_of_injOn, hs]
    intro x hx y hy hxy
    change x - a = y - a at hxy
    have hx' := hmin x hx
    have hy' := hmin y hy
    omega
  have hF (x : ℕ) (hx : x ∈ t) : x < 14 * 18 := by
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hx
    have := hmax y hy
    unfold d at hsum
    omega
  have hmask (x : ℕ) (hx : x ∈ t) : (possible B d).testBit x = true := by
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hx
    apply marked
    by_cases hya : y = a
    · exact Or.inl (by rw [hya, Nat.sub_self])
    by_cases hyz : y = z
    · exact Or.inr (Or.inl (by rw [hyz]))
    have hh := hmiddle y hy hya hyz
    right; right
    unfold d
    omega
  have htrue := search_true k 18 t hk hF _ _ hmask (misses ht h0)
  exact ⟨d, hd, hsum, ⟨a, ha0, z, hz, rfl⟩, htrue⟩

private theorem excluded {k D I B : ℕ} (hD : LowerBound k D)
    (hI : LowerBound (k - 2) I) (hi : 0 < I)
    (hBD : B < D) (hm : 2 * B ≤ 250 + I)
    (hc : impossible k D I B = true) : ¬ Feasible k B := by
  rintro ⟨s, hs, ha, hlong⟩
  obtain ⟨d, hd, hsum, _, htrue⟩ := localize hD hI hi hBD hm hs ha hlong
  have hfalse := List.all_eq_true.mp hc (d - D) (List.mem_range.mpr (by omega))
  rw [Nat.add_sub_of_le hd, htrue] at hfalse
  contradiction

/-- At 25 sites an ordinary extremizer, of diameter 110, can never minimize
the second largest distance. Even diameter 111 does not suffice. -/
public theorem needExtraRoom {s : Finset ℕ} (hs : #s = 25)
    (ha : IsAdmissible s) (h : AtMostOneLong s 106) :
    ∃ a ∈ s, ∃ b ∈ s, 112 ≤ b - a := by
  obtain ⟨d, hd, _, ⟨a, ha', z, hz, he⟩, ht⟩ :=
    localize AdmissibleTupleSmall.lower25 AdmissibleTupleSmall.lower23
      (by decide) (by decide) (by decide) hs ha h
  refine ⟨a, ha', z, hz, ?_⟩
  by_contra! hlt
  have : d = 110 ∨ d = 111 := by omega
  rcases this with he' | he'
  · rw [he'] at ht
    exact (by decide +kernel : search 25 18 (mkTable 251) (possible 106 110) ≠ true) ht
  · rw [he'] at ht
    exact (by decide +kernel : search 25 18 (mkTable 251) (possible 106 111) ≠ true) ht

private theorem least {k b : ℕ} (hl : ¬ Feasible k (b - 1)) (hu : Feasible k b) :
    IsLeast {B | Feasible k B} b := by
  refine ⟨hu, ?_⟩
  intro B hB
  by_contra! h
  obtain ⟨s, hs, ha, hh⟩ := hB
  refine hl ⟨s, hs, ha, ?_⟩
  intro x hx y hy hxy u hu v hv huv
  exact hh x hx y hy (by omega) u hu v hv (by omega)

private theorem produce {k B : ℕ} (xs : List ℕ) (d a : ℕ)
    (hc : xs.toFinset.card = k)
    (hv : xs.all (fun x ↦ decide (x ≤ d ∧ (x = 0 ∨ x = d ∨ (d - B ≤ x ∧ x ≤ B))) &&
      Nat.beq (Nat.gcd (a + x) k.factorial) 1) = true) :
    Feasible k B := by
  have h (x : ℕ) (hx : x ∈ xs.toFinset) :
      (x ≤ d ∧ (x = 0 ∨ x = d ∨ (d - B ≤ x ∧ x ≤ B))) ∧ Nat.gcd (a + x) k.factorial = 1 := by
    have hm := List.all_eq_true.mp hv x (List.mem_toFinset.mp hx)
    simpa only [Bool.and_eq_true, decide_eq_true_eq, Nat.beq_eq] using hm
  have endpoints (x : ℕ) (hx : x ∈ xs.toFinset) (y : ℕ) (hy : y ∈ xs.toFinset)
      (hxy : B < y - x) : x = 0 ∧ y = d := by
    have hx' := (h x hx).1
    have hy' := (h y hy).1
    omega
  refine ⟨xs.toFinset, hc, ?_, ?_⟩
  case refine_2 =>
    intro x hx y hy hxy u hu v hv huv
    have h₁ := endpoints x hx y hy hxy
    have h₂ := endpoints u hu v hv huv
    exact ⟨h₁.1.trans h₂.1.symm, h₁.2.trans h₂.2.symm⟩
  intro p hp
  by_cases hl : p ≤ k
  · refine ⟨-(a : ZMod p), fun x hx he ↦ ?_⟩
    have ha : p ∣ a + x := (ZMod.natCast_eq_zero_iff _ _).mp (by
      rw [Nat.cast_add, he, add_neg_cancel])
    have ht := Nat.dvd_gcd ha (Nat.dvd_factorial hp.pos hl)
    rw [(h x hx).2] at ht
    exact hp.not_dvd_one ht
  · let : NeZero p := ⟨hp.ne_zero⟩
    have hcard : #(xs.toFinset.image fun x : ℕ ↦ (x : ZMod p)) < #(univ : Finset (ZMod p)) := by
      rw [card_univ, ZMod.card]
      exact card_image_le.trans_lt (by rw [hc]; exact Nat.lt_of_not_ge hl)
    obtain ⟨r, _, hr⟩ := exists_mem_notMem_of_card_lt_card hcard
    exact ⟨r, fun x hx he ↦ hr (mem_image.mpr ⟨x, hx, he⟩)⟩


/-- With 4 positions, the optimal bound after exempting one pair is 6. -/
public theorem exact4 : IsLeast {B | Feasible 4 B} 6 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower4 AdmissibleTupleSmall.lower2
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8]
      8 5 (by decide +kernel) (by decide +kernel)

/-- With 5 positions, the optimal bound after exempting one pair is 10. -/
public theorem exact5 : IsLeast {B | Feasible 5 B} 10 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower5 AdmissibleTupleSmall.lower3
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12]
      12 101 (by decide +kernel) (by decide +kernel)

/-- With 6 positions, the optimal bound after exempting one pair is 12. -/
public theorem exact6 : IsLeast {B | Feasible 6 B} 12 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower6 AdmissibleTupleSmall.lower4
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16]
      16 97 (by decide +kernel) (by decide +kernel)

/-- With 7 positions, the optimal bound after exempting one pair is 18. -/
public theorem exact7 : IsLeast {B | Feasible 7 B} 18 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower7 AdmissibleTupleSmall.lower5
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20]
      20 221 (by decide +kernel) (by decide +kernel)

/-- With 8 positions, the optimal bound after exempting one pair is 24. -/
public theorem exact8 : IsLeast {B | Feasible 8 B} 24 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower8 AdmissibleTupleSmall.lower6
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26]
      26 221 (by decide +kernel) (by decide +kernel)

/-- With 9 positions, the optimal bound after exempting one pair is 28. -/
public theorem exact9 : IsLeast {B | Feasible 9 B} 28 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower9 AdmissibleTupleSmall.lower7
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30]
      30 221 (by decide +kernel) (by decide +kernel)

/-- With 10 positions, the optimal bound after exempting one pair is 30. -/
public theorem exact10 : IsLeast {B | Feasible 10 B} 30 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower10 AdmissibleTupleSmall.lower8
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32]
      32 221 (by decide +kernel) (by decide +kernel)

/-- With 11 positions, the optimal bound after exempting one pair is 34. -/
public theorem exact11 : IsLeast {B | Feasible 11 B} 34 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower11 AdmissibleTupleSmall.lower9
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36]
      36 68261 (by decide +kernel) (by decide +kernel)

/-- With 12 positions, the optimal bound after exempting one pair is 40. -/
public theorem exact12 : IsLeast {B | Feasible 12 B} 40 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower12 AdmissibleTupleSmall.lower10
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42]
      42 68261 (by decide +kernel) (by decide +kernel)

/-- With 13 positions, the optimal bound after exempting one pair is 46. -/
public theorem exact13 : IsLeast {B | Feasible 13 B} 46 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower13 AdmissibleTupleSmall.lower11
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48]
      48 816701 (by decide +kernel) (by decide +kernel)

/-- With 14 positions, the optimal bound after exempting one pair is 48. -/
public theorem exact14 : IsLeast {B | Feasible 14 B} 48 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower14 AdmissibleTupleSmall.lower12
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50]
      50 1066181 (by decide +kernel) (by decide +kernel)

/-- With 15 positions, the optimal bound after exempting one pair is 54. -/
public theorem exact15 : IsLeast {B | Feasible 15 B} 54 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower15 AdmissibleTupleSmall.lower13
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56]
      56 1066181 (by decide +kernel) (by decide +kernel)

/-- With 16 positions, the optimal bound after exempting one pair is 58. -/
public theorem exact16 : IsLeast {B | Feasible 16 B} 58 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower16 AdmissibleTupleSmall.lower14
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 12, 14, 20, 26, 30, 32, 36, 42, 44, 50, 54, 56, 60]
      60 1074077 (by decide +kernel) (by decide +kernel)

/-- With 17 positions, the optimal bound after exempting one pair is 62. -/
public theorem exact17 : IsLeast {B | Feasible 17 B} 62 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower17 AdmissibleTupleSmall.lower15
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 16, 18, 24, 28, 30, 34, 40, 46, 48, 54, 58, 60,
       66]
      66 156613393 (by decide +kernel) (by decide +kernel)

/-- With 18 positions, the optimal bound after exempting one pair is 66. -/
public theorem exact18 : IsLeast {B | Feasible 18 B} 66 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower18 AdmissibleTupleSmall.lower16
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 16, 18, 24, 28, 30, 34, 40, 46, 48, 54, 58, 60,
       66, 70]
      70 156613393 (by decide +kernel) (by decide +kernel)

/-- With 19 positions, the optimal bound after exempting one pair is 72. -/
public theorem exact19 : IsLeast {B | Feasible 19 B} 72 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower19 AdmissibleTupleSmall.lower17
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 66,
       70, 72, 76]
      76 398888377 (by decide +kernel) (by decide +kernel)

/-- With 20 positions, the optimal bound after exempting one pair is 78. -/
public theorem exact20 : IsLeast {B | Feasible 20 B} 78 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower20 AdmissibleTupleSmall.lower18
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 20, 26, 30, 36, 38, 42, 48, 50, 56, 62, 66,
       68, 72, 78, 80]
      80 1038887741 (by decide +kernel) (by decide +kernel)

/-- With 21 positions, the optimal bound after exempting one pair is 82. -/
public theorem exact21 : IsLeast {B | Feasible 21 B} 82 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower21 AdmissibleTupleSmall.lower19
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 8, 12, 14, 18, 24, 30, 32, 38, 42, 44, 50, 54, 60, 68,
       72, 74, 78, 80, 84]
      84 29 (by decide +kernel) (by decide +kernel)

/-- With 22 positions, the optimal bound after exempting one pair is 86. -/
public theorem exact22 : IsLeast {B | Feasible 22 B} 86 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower22 AdmissibleTupleSmall.lower20
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 66,
       70, 72, 76, 82, 84, 90]
      90 1038887737 (by decide +kernel) (by decide +kernel)

/-- With 23 positions, the optimal bound after exempting one pair is 90. -/
public theorem exact23 : IsLeast {B | Feasible 23 B} 90 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower23 AdmissibleTupleSmall.lower21
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 66,
       70, 72, 76, 82, 84, 90, 94]
      94 1038887737 (by decide +kernel) (by decide +kernel)

/-- With 24 positions, the optimal bound after exempting one pair is 96. -/
public theorem exact24 : IsLeast {B | Feasible 24 B} 96 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower24 AdmissibleTupleSmall.lower22
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 60, 66, 70,
       72, 76, 82, 84, 90, 94, 96, 100]
      100 1868575057 (by decide +kernel) (by decide +kernel)

/-- With 25 positions, the optimal bound after exempting one pair is 106. -/
public theorem exact25 : IsLeast {B | Feasible 25 B} 106 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower25 AdmissibleTupleSmall.lower23
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 6, 10, 12, 16, 22, 24, 30, 34, 36, 40, 42, 52, 54, 64, 66,
       72, 76, 82, 84, 90, 94, 100, 106, 112]
      112 15290939737 (by decide +kernel) (by decide +kernel)

/-- With 26 positions, the optimal bound after exempting one pair is 112. -/
public theorem exact26 : IsLeast {B | Feasible 26 B} 112 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower26 AdmissibleTupleSmall.lower24
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 14, 18, 20, 24, 30, 32, 38, 42, 44, 48, 54, 62, 68, 72,
       74, 80, 84, 90, 98, 102, 104, 108, 110, 114]
      114 48104227709 (by decide +kernel) (by decide +kernel)

/-- With 27 positions, the optimal bound after exempting one pair is 118. -/
public theorem exact27 : IsLeast {B | Feasible 27 B} 118 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower27 AdmissibleTupleSmall.lower25
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120]
      120 3547008581 (by decide +kernel) (by decide +kernel)

/-- With 28 positions, the optimal bound after exempting one pair is 122. -/
public theorem exact28 : IsLeast {B | Feasible 28 B} 122 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower28 AdmissibleTupleSmall.lower26
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 16, 18, 24, 28, 30, 34, 36, 46, 48, 58, 60, 66,
       70, 76, 78, 84, 88, 94, 100, 106, 114, 118, 120, 126]
      126 31014137233 (by decide +kernel) (by decide +kernel)

/-- With 29 positions, the optimal bound after exempting one pair is 126. -/
public theorem exact29 : IsLeast {B | Feasible 29 B} 126 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower29 AdmissibleTupleSmall.lower27
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 16, 18, 28, 30, 34, 36, 48, 58, 60, 64, 66, 70,
       76, 78, 84, 88, 94, 100, 106, 108, 114, 118, 120, 126, 130]
      130 3256300520713 (by decide +kernel) (by decide +kernel)

/-- With 30 positions, the optimal bound after exempting one pair is 132. -/
public theorem exact30 : IsLeast {B | Feasible 30 B} 132 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower30 AdmissibleTupleSmall.lower28
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 16, 18, 28, 30, 34, 36, 48, 58, 60, 64, 66, 70,
       76, 78, 84, 88, 94, 100, 106, 108, 114, 118, 120, 126, 130, 136]
      136 3256300520713 (by decide +kernel) (by decide +kernel)

/-- With 31 positions, the optimal bound after exempting one pair is 138. -/
public theorem exact31 : IsLeast {B | Feasible 31 B} 138 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower31 AdmissibleTupleSmall.lower29
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140]
      140 28916382960581 (by decide +kernel) (by decide +kernel)

/-- With 32 positions, the optimal bound after exempting one pair is 144. -/
public theorem exact32 : IsLeast {B | Feasible 32 B} 144 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower32 AdmissibleTupleSmall.lower30
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146]
      146 28916382960581 (by decide +kernel) (by decide +kernel)

/-- With 33 positions, the optimal bound after exempting one pair is 150. -/
public theorem exact33 : IsLeast {B | Feasible 33 B} 150 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower33 AdmissibleTupleSmall.lower31
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152]
      152 571851952456901 (by decide +kernel) (by decide +kernel)

/-- With 34 positions, the optimal bound after exempting one pair is 154. -/
public theorem exact34 : IsLeast {B | Feasible 34 B} 154 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower34 AdmissibleTupleSmall.lower32
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156]
      156 571851952456901 (by decide +kernel) (by decide +kernel)

/-- With 35 positions, the optimal bound after exempting one pair is 156. -/
public theorem exact35 : IsLeast {B | Feasible 35 B} 156 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower35 AdmissibleTupleSmall.lower33
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158]
      158 571851952456901 (by decide +kernel) (by decide +kernel)

/-- With 36 positions, the optimal bound after exempting one pair is 160. -/
public theorem exact36 : IsLeast {B | Feasible 36 B} 160 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower36 AdmissibleTupleSmall.lower34
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162]
      162 321274040872901 (by decide +kernel) (by decide +kernel)

/-- With 37 positions, the optimal bound after exempting one pair is 166. -/
public theorem exact37 : IsLeast {B | Feasible 37 B} 166 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower37 AdmissibleTupleSmall.lower35
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168]
      168 1789404187876421 (by decide +kernel) (by decide +kernel)

/-- With 38 positions, the optimal bound after exempting one pair is 174. -/
public theorem exact38 : IsLeast {B | Feasible 38 B} 174 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower38 AdmissibleTupleSmall.lower36
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176]
      176 1789404187876421 (by decide +kernel) (by decide +kernel)

/-- With 39 positions, the optimal bound after exempting one pair is 180. -/
public theorem exact39 : IsLeast {B | Feasible 39 B} 180 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower39 AdmissibleTupleSmall.lower37
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182]
      182 1789404187876421 (by decide +kernel) (by decide +kernel)

/-- With 40 positions, the optimal bound after exempting one pair is 184. -/
public theorem exact40 : IsLeast {B | Feasible 40 B} 184 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower40 AdmissibleTupleSmall.lower38
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186]
      186 1789404187876421 (by decide +kernel) (by decide +kernel)

/-- With 41 positions, the optimal bound after exempting one pair is 186. -/
public theorem exact41 : IsLeast {B | Feasible 41 B} 186 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower41 AdmissibleTupleSmall.lower39
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188]
      188 1789404187876421 (by decide +kernel) (by decide +kernel)

/-- With 42 positions, the optimal bound after exempting one pair is 192. -/
public theorem exact42 : IsLeast {B | Feasible 42 B} 192 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower42 AdmissibleTupleSmall.lower40
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 70,
       72, 76, 82, 84, 90, 94, 96, 112, 114, 130, 132, 136, 142, 144, 150, 154,
       156, 160, 166, 172, 174, 180, 184, 186, 192, 196]
      196 641585495997616057 (by decide +kernel) (by decide +kernel)

/-- With 43 positions, the optimal bound after exempting one pair is 198. -/
public theorem exact43 : IsLeast {B | Feasible 43 B} 198 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower43 AdmissibleTupleSmall.lower41
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188, 198, 200]
      200 4382993198979700421 (by decide +kernel) (by decide +kernel)

/-- With 44 positions, the optimal bound after exempting one pair is 208. -/
public theorem exact44 : IsLeast {B | Feasible 44 B} 208 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower44 AdmissibleTupleSmall.lower42
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188, 198, 200, 210]
      210 4382993198979700421 (by decide +kernel) (by decide +kernel)

/-- With 45 positions, the optimal bound after exempting one pair is 210. -/
public theorem exact45 : IsLeast {B | Feasible 45 B} 210 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower45 AdmissibleTupleSmall.lower43
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188, 198, 200, 210, 212]
      212 4382993198979700421 (by decide +kernel) (by decide +kernel)

/-- With 46 positions, the optimal bound after exempting one pair is 214. -/
public theorem exact46 : IsLeast {B | Feasible 46 B} 214 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower46 AdmissibleTupleSmall.lower44
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188, 198, 200, 210, 212, 216]
      216 4703569086403492421 (by decide +kernel) (by decide +kernel)

/-- With 47 positions, the optimal bound after exempting one pair is 222. -/
public theorem exact47 : IsLeast {B | Feasible 47 B} 222 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower47 AdmissibleTupleSmall.lower45
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 70,
       72, 76, 82, 84, 90, 94, 96, 112, 114, 130, 132, 136, 142, 144, 150, 154,
       156, 160, 166, 172, 174, 180, 184, 186, 192, 196, 210, 214, 220, 222, 226]
      226 977772172403784928057 (by decide +kernel) (by decide +kernel)

/-- With 48 positions, the optimal bound after exempting one pair is 234. -/
public theorem exact48 : IsLeast {B | Feasible 48 B} 234 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower48 AdmissibleTupleSmall.lower46
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 20, 26, 30, 32, 36, 42, 48, 50, 56, 60, 68,
       72, 78, 86, 92, 98, 102, 110, 116, 120, 126, 132, 138, 140, 146, 152, 156,
       158, 162, 168, 170, 176, 180, 182, 186, 188, 210, 212, 218, 222, 228, 230, 236]
      236 394978704992568061061 (by decide +kernel) (by decide +kernel)

/-- With 49 positions, the optimal bound after exempting one pair is 238. -/
public theorem exact49 : IsLeast {B | Feasible 49 B} 238 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTupleSmall.lower49 AdmissibleTupleSmall.lower47
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 20, 26, 30, 32, 36, 42, 48, 50, 56, 60, 68,
       72, 78, 86, 92, 98, 102, 110, 116, 120, 126, 132, 138, 140, 146, 152, 156,
       158, 162, 168, 170, 176, 180, 182, 186, 188, 210, 212, 218, 222, 228, 230, 236,
       240]
      240 394978704992568061061 (by decide +kernel) (by decide +kernel)

/-- With 50 positions, the optimal bound after exempting one pair is 244. -/
public theorem exact50 : IsLeast {B | Feasible 50 B} 244 := by
  refine least ?_ ?_
  · exact excluded AdmissibleTuple50.lower AdmissibleTupleSmall.lower48
      (by decide) (by decide) (by decide) (by decide +kernel)
  · exact produce
      [0, 2, 6, 8, 12, 18, 20, 26, 30, 32, 36, 42, 48, 50, 56, 62,
       68, 72, 78, 86, 90, 96, 98, 102, 110, 116, 120, 128, 132, 138, 140, 146,
       152, 156, 158, 162, 168, 176, 182, 186, 188, 198, 200, 210, 212, 216, 230, 240,
       242, 246]
      246 2133810514755707092421 (by decide +kernel) (by decide +kernel)

end LeapsInBounds.Proofs.OneExceptionalPair
