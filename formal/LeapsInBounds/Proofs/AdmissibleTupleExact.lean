module

public import LeapsInBounds.Statements.AdmissibleTuple
import LeapsInBounds.Proofs.AdmissibleTuple50
import LeapsInBounds.Proofs.AdmissibleTupleSmall
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.ZMod.Basic

/-!
# Exact diameters of admissible tuples from 2 through 50

For each size we prove both bounds and identify the least possible diameter.
A translation that makes every site coprime to the factorial suffices to
witness all omitted residues. The kernel checks this and the actual sites.

The 40 shifts are from OpenAI's PrimeGaps186, Equation (1.3) of its paper.
The 38 shifts are the ones in Song and Yue, arXiv:2612.03693, Theorem 4.1.
Other constructions come from the corresponding upper-bound certificates
in Leaps in Bounds. The lower bounds use the existing H(50) kernel search.
-/

open Finset LeapsInBounds.AdmissibleTuple

namespace LeapsInBounds.Proofs.AdmissibleTupleExact

private theorem produce {k d : ℕ} (xs : List ℕ) (a : ℕ)
    (hc : xs.toFinset.card = k)
    (hv : xs.all (fun x ↦ decide (x ≤ d) && Nat.beq (Nat.gcd (a + x) k.factorial) 1) = true) :
    UpperBound k d := by
  have h (x : ℕ) (hx : x ∈ xs.toFinset) : x ≤ d ∧ Nat.gcd (a + x) k.factorial = 1 := by
    have hm := List.all_eq_true.mp hv x (List.mem_toFinset.mp hx)
    simpa only [Bool.and_eq_true, decide_eq_true_eq, Nat.beq_eq] using hm
  refine ⟨xs.toFinset, hc, ?_, fun x hx ↦ (h x hx).1⟩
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

private theorem exactValue {k d : ℕ} (hl : LowerBound k d) (hu : UpperBound k d) :
    IsLeast {D | UpperBound k D} d :=
  ⟨hu, fun _ hb ↦ hl.le_of_upperBound hb⟩

/-- An admissible 2-tuple of diameter 2. -/
public theorem upper2 : UpperBound 2 2 := by
  exact produce
    [0, 2]
    1 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 2-tuple has diameter 2. -/
public theorem exact2 : IsLeast {D | UpperBound 2 D} 2 :=
  exactValue AdmissibleTupleSmall.lower2 upper2

/-- An admissible 3-tuple of diameter 6. -/
public theorem upper3 : UpperBound 3 6 := by
  exact produce
    [0, 4, 6]
    1 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 3-tuple has diameter 6. -/
public theorem exact3 : IsLeast {D | UpperBound 3 D} 6 :=
  exactValue AdmissibleTupleSmall.lower3 upper3

/-- An admissible 4-tuple of diameter 8. -/
public theorem upper4 : UpperBound 4 8 := by
  exact produce
    [0, 2, 6, 8]
    5 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 4-tuple has diameter 8. -/
public theorem exact4 : IsLeast {D | UpperBound 4 D} 8 :=
  exactValue AdmissibleTupleSmall.lower4 upper4

/-- An admissible 5-tuple of diameter 12. -/
public theorem upper5 : UpperBound 5 12 := by
  exact produce
    [0, 4, 6, 10, 12]
    97 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 5-tuple has diameter 12. -/
public theorem exact5 : IsLeast {D | UpperBound 5 D} 12 :=
  exactValue AdmissibleTupleSmall.lower5 upper5

/-- An admissible 6-tuple of diameter 16. -/
public theorem upper6 : UpperBound 6 16 := by
  exact produce
    [0, 4, 6, 10, 12, 16]
    97 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 6-tuple has diameter 16. -/
public theorem exact6 : IsLeast {D | UpperBound 6 D} 16 :=
  exactValue AdmissibleTupleSmall.lower6 upper6

/-- An admissible 7-tuple of diameter 20. -/
public theorem upper7 : UpperBound 7 20 := by
  exact produce
    [0, 2, 8, 12, 14, 18, 20]
    389 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 7-tuple has diameter 20. -/
public theorem exact7 : IsLeast {D | UpperBound 7 D} 20 :=
  exactValue AdmissibleTupleSmall.lower7 upper7

/-- An admissible 8-tuple of diameter 26. -/
public theorem upper8 : UpperBound 8 26 := by
  exact produce
    [0, 6, 8, 14, 18, 20, 24, 26]
    173 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 8-tuple has diameter 26. -/
public theorem exact8 : IsLeast {D | UpperBound 8 D} 26 :=
  exactValue AdmissibleTupleSmall.lower8 upper8

/-- An admissible 9-tuple of diameter 30. -/
public theorem upper9 : UpperBound 9 30 := by
  exact produce
    [0, 4, 10, 12, 18, 22, 24, 28, 30]
    169 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 9-tuple has diameter 30. -/
public theorem exact9 : IsLeast {D | UpperBound 9 D} 30 :=
  exactValue AdmissibleTupleSmall.lower9 upper9

/-- An admissible 10-tuple of diameter 32. -/
public theorem upper10 : UpperBound 10 32 := by
  exact produce
    [0, 2, 6, 12, 14, 20, 24, 26, 30, 32]
    797 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 10-tuple has diameter 32. -/
public theorem exact10 : IsLeast {D | UpperBound 10 D} 32 :=
  exactValue AdmissibleTupleSmall.lower10 upper10

/-- An admissible 11-tuple of diameter 36. -/
public theorem upper11 : UpperBound 11 36 := by
  exact produce
    [0, 4, 6, 10, 16, 18, 24, 28, 30, 34, 36]
    31033 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 11-tuple has diameter 36. -/
public theorem exact11 : IsLeast {D | UpperBound 11 D} 36 :=
  exactValue AdmissibleTupleSmall.lower11 upper11

/-- An admissible 12-tuple of diameter 42. -/
public theorem upper12 : UpperBound 12 42 := by
  exact produce
    [0, 6, 10, 12, 16, 22, 24, 30, 34, 36, 40, 42]
    61057 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 12-tuple has diameter 42. -/
public theorem exact12 : IsLeast {D | UpperBound 12 D} 42 :=
  exactValue AdmissibleTupleSmall.lower12 upper12

/-- An admissible 13-tuple of diameter 48. -/
public theorem upper13 : UpperBound 13 48 := by
  exact produce
    [0, 6, 12, 16, 18, 22, 28, 30, 36, 40, 42, 46, 48]
    174241 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 13-tuple has diameter 48. -/
public theorem exact13 : IsLeast {D | UpperBound 13 D} 48 :=
  exactValue AdmissibleTupleSmall.lower13 upper13

/-- An admissible 14-tuple of diameter 50. -/
public theorem upper14 : UpperBound 14 50 := by
  exact produce
    [0, 2, 8, 14, 18, 20, 24, 30, 32, 38, 42, 44, 48, 50]
    1035869 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 14-tuple has diameter 50. -/
public theorem exact14 : IsLeast {D | UpperBound 14 D} 50 :=
  exactValue AdmissibleTupleSmall.lower14 upper14

/-- An admissible 15-tuple of diameter 56. -/
public theorem upper15 : UpperBound 15 56 := by
  exact produce
    [0, 6, 8, 14, 20, 24, 26, 30, 36, 38, 44, 48, 50, 54, 56]
    945773 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 15-tuple has diameter 56. -/
public theorem exact15 : IsLeast {D | UpperBound 15 D} 56 :=
  exactValue AdmissibleTupleSmall.lower15 upper15

/-- An admissible 16-tuple of diameter 60. -/
public theorem upper16 : UpperBound 16 60 := by
  exact produce
    [0, 4, 6, 10, 16, 18, 24, 28, 30, 34, 40, 46, 48, 54, 58, 60]
    937873 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 16-tuple has diameter 60. -/
public theorem exact16 : IsLeast {D | UpperBound 16 D} 60 :=
  exactValue AdmissibleTupleSmall.lower16 upper16

/-- An admissible 17-tuple of diameter 66. -/
public theorem upper17 : UpperBound 17 66 := by
  exact produce
    [0, 6, 8, 12, 18, 20, 26, 32, 36, 38, 42, 48, 50, 56, 60, 62,
     66]
    17320301 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 17-tuple has diameter 66. -/
public theorem exact17 : IsLeast {D | UpperBound 17 D} 66 :=
  exactValue AdmissibleTupleSmall.lower17 upper17

/-- An admissible 18-tuple of diameter 70. -/
public theorem upper18 : UpperBound 18 70 := by
  exact produce
    [0, 4, 10, 12, 16, 22, 24, 30, 36, 40, 42, 46, 52, 54, 60, 64,
     66, 70]
    69212137 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 18-tuple has diameter 70. -/
public theorem exact18 : IsLeast {D | UpperBound 18 D} 70 :=
  exactValue AdmissibleTupleSmall.lower18 upper18

/-- An admissible 19-tuple of diameter 76. -/
public theorem upper19 : UpperBound 19 76 := by
  exact produce
    [0, 6, 10, 16, 18, 22, 28, 30, 36, 42, 46, 48, 52, 58, 60, 66,
     70, 72, 76]
    518971441 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 19-tuple has diameter 76. -/
public theorem exact19 : IsLeast {D | UpperBound 19 D} 76 :=
  exactValue AdmissibleTupleSmall.lower19 upper19

/-- An admissible 20-tuple of diameter 80. -/
public theorem upper20 : UpperBound 20 80 := by
  exact produce
    [0, 2, 8, 12, 14, 18, 24, 30, 32, 38, 42, 44, 50, 54, 60, 68,
     72, 74, 78, 80]
    29 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 20-tuple has diameter 80. -/
public theorem exact20 : IsLeast {D | UpperBound 20 D} 80 :=
  exactValue AdmissibleTupleSmall.lower20 upper20

/-- An admissible 21-tuple of diameter 84. -/
public theorem upper21 : UpperBound 21 84 := by
  exact produce
    [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 66,
     70, 72, 76, 82, 84]
    1038887737 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 21-tuple has diameter 84. -/
public theorem exact21 : IsLeast {D | UpperBound 21 D} 84 :=
  exactValue AdmissibleTupleSmall.lower21 upper21

/-- An admissible 22-tuple of diameter 90. -/
public theorem upper22 : UpperBound 22 90 := by
  exact produce
    [0, 6, 8, 14, 18, 20, 24, 30, 36, 38, 44, 48, 50, 56, 60, 66,
     74, 78, 80, 84, 86, 90]
    727476773 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 22-tuple has diameter 90. -/
public theorem exact22 : IsLeast {D | UpperBound 22 D} 90 :=
  exactValue AdmissibleTupleSmall.lower22 upper22

/-- An admissible 23-tuple of diameter 94. -/
public theorem upper23 : UpperBound 23 94 := by
  exact produce
    [0, 4, 10, 12, 18, 22, 24, 28, 34, 40, 42, 48, 52, 54, 60, 64,
     70, 78, 82, 84, 88, 90, 94]
    18958809889 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 23-tuple has diameter 94. -/
public theorem exact23 : IsLeast {D | UpperBound 23 D} 94 :=
  exactValue AdmissibleTupleSmall.lower23 upper23

/-- An admissible 24-tuple of diameter 100. -/
public theorem upper24 : UpperBound 24 100 := by
  exact produce
    [0, 4, 6, 12, 16, 24, 30, 34, 40, 42, 46, 52, 54, 60, 66, 70,
     72, 76, 82, 84, 90, 94, 96, 100]
    17280035737 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 24-tuple has diameter 100. -/
public theorem exact24 : IsLeast {D | UpperBound 24 D} 100 :=
  exactValue AdmissibleTupleSmall.lower24 upper24

/-- An admissible 25-tuple of diameter 110. -/
public theorem upper25 : UpperBound 25 110 := by
  exact produce
    [0, 8, 12, 14, 20, 24, 32, 38, 42, 48, 54, 60, 62, 68, 74, 78,
     80, 84, 90, 92, 98, 102, 104, 108, 110]
    4982592389 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 25-tuple has diameter 110. -/
public theorem exact25 : IsLeast {D | UpperBound 25 D} 110 :=
  exactValue AdmissibleTupleSmall.lower25 upper25

/-- An admissible 26-tuple of diameter 114. -/
public theorem upper26 : UpperBound 26 114 := by
  exact produce
    [0, 4, 6, 10, 12, 16, 24, 30, 34, 40, 42, 46, 52, 60, 66, 70,
     72, 76, 82, 84, 90, 94, 96, 100, 112, 114]
    1868575057 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 26-tuple has diameter 114. -/
public theorem exact26 : IsLeast {D | UpperBound 26 D} 114 :=
  exactValue AdmissibleTupleSmall.lower26 upper26

/-- An admissible 27-tuple of diameter 120. -/
public theorem upper27 : UpperBound 27 120 := by
  exact produce
    [0, 4, 10, 18, 22, 24, 30, 34, 42, 48, 52, 58, 64, 70, 72, 78,
     84, 88, 90, 94, 100, 102, 108, 112, 114, 118, 120]
    433437769 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 27-tuple has diameter 120. -/
public theorem exact27 : IsLeast {D | UpperBound 27 D} 120 :=
  exactValue AdmissibleTupleSmall.lower27 upper27

/-- An admissible 28-tuple of diameter 126. -/
public theorem upper28 : UpperBound 28 126 := by
  exact produce
    [0, 6, 10, 12, 16, 22, 24, 30, 34, 36, 40, 42, 52, 54, 64, 66,
     72, 76, 82, 84, 90, 94, 100, 106, 112, 120, 124, 126]
    15290939737 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 28-tuple has diameter 126. -/
public theorem exact28 : IsLeast {D | UpperBound 28 D} 126 :=
  exactValue AdmissibleTupleSmall.lower28 upper28

/-- An admissible 29-tuple of diameter 130. -/
public theorem upper29 : UpperBound 29 130 := by
  exact produce
    [0, 4, 10, 12, 16, 22, 24, 30, 36, 42, 46, 52, 54, 60, 64, 66,
     70, 72, 82, 94, 96, 100, 102, 112, 114, 120, 124, 126, 130]
    19148996497 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 29-tuple has diameter 130. -/
public theorem exact29 : IsLeast {D | UpperBound 29 D} 130 :=
  exactValue AdmissibleTupleSmall.lower29 upper29

/-- An admissible 30-tuple of diameter 136. -/
public theorem upper30 : UpperBound 30 136 := by
  exact produce
    [0, 6, 10, 16, 18, 22, 28, 30, 36, 42, 48, 52, 58, 60, 66, 70,
     72, 76, 78, 88, 100, 102, 106, 108, 118, 120, 126, 130, 132, 136]
    9702495018841 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 30-tuple has diameter 136. -/
public theorem exact30 : IsLeast {D | UpperBound 30 D} 136 :=
  exactValue AdmissibleTupleSmall.lower30 upper30

/-- An admissible 31-tuple of diameter 140. -/
public theorem upper31 : UpperBound 31 140 := by
  exact produce
    [0, 2, 8, 12, 20, 24, 30, 38, 42, 44, 50, 54, 62, 68, 72, 78,
     84, 90, 92, 98, 104, 108, 110, 114, 120, 122, 128, 132, 134, 138, 140]
    565407003165749 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 31-tuple has diameter 140. -/
public theorem exact31 : IsLeast {D | UpperBound 31 D} 140 :=
  exactValue AdmissibleTupleSmall.lower31 upper31

/-- An admissible 32-tuple of diameter 146. -/
public theorem upper32 : UpperBound 32 146 := by
  exact produce
    [0, 6, 8, 14, 18, 26, 30, 36, 44, 48, 50, 56, 60, 68, 74, 78,
     84, 90, 96, 98, 104, 110, 114, 116, 120, 126, 128, 134, 138, 140, 144, 146]
    192781646091773 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 32-tuple has diameter 146. -/
public theorem exact32 : IsLeast {D | UpperBound 32 D} 146 :=
  exactValue AdmissibleTupleSmall.lower32 upper32

/-- An admissible 33-tuple of diameter 152. -/
public theorem upper33 : UpperBound 33 152 := by
  exact produce
    [0, 6, 12, 14, 20, 24, 32, 36, 42, 50, 54, 56, 62, 66, 74, 80,
     84, 90, 96, 102, 104, 110, 116, 120, 122, 126, 132, 134, 140, 144, 146, 150,
     152]
    600765186125837 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 33-tuple has diameter 152. -/
public theorem exact33 : IsLeast {D | UpperBound 33 D} 152 :=
  exactValue AdmissibleTupleSmall.lower33 upper33

/-- An admissible 34-tuple of diameter 156. -/
public theorem upper34 : UpperBound 34 156 := by
  exact produce
    [0, 4, 10, 16, 18, 24, 28, 36, 40, 46, 54, 58, 60, 66, 70, 78,
     84, 88, 94, 100, 106, 108, 114, 120, 124, 126, 130, 136, 138, 144, 148, 150,
     154, 156]
    600765186125833 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 34-tuple has diameter 156. -/
public theorem exact34 : IsLeast {D | UpperBound 34 D} 156 :=
  exactValue AdmissibleTupleSmall.lower34 upper34

/-- An admissible 35-tuple of diameter 158. -/
public theorem upper35 : UpperBound 35 158 := by
  exact produce
    [0, 2, 6, 12, 18, 20, 26, 30, 38, 42, 48, 56, 60, 62, 68, 72,
     80, 86, 90, 96, 102, 108, 110, 116, 122, 126, 128, 132, 138, 140, 146, 150,
     152, 156, 158]
    568624089648341 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 35-tuple has diameter 158. -/
public theorem exact35 : IsLeast {D | UpperBound 35 D} 158 :=
  exactValue AdmissibleTupleSmall.lower35 upper35

/-- An admissible 36-tuple of diameter 162. -/
public theorem upper36 : UpperBound 36 162 := by
  exact produce
    [0, 4, 6, 10, 16, 22, 24, 30, 34, 42, 46, 52, 60, 64, 66, 72,
     76, 84, 90, 94, 100, 106, 112, 114, 120, 126, 130, 132, 136, 142, 144, 150,
     154, 156, 160, 162]
    867390061152337 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 36-tuple has diameter 162. -/
public theorem exact36 : IsLeast {D | UpperBound 36 D} 162 :=
  exactValue AdmissibleTupleSmall.lower36 upper36

/-- An admissible 37-tuple of diameter 168. -/
public theorem upper37 : UpperBound 37 168 := by
  exact produce
    [0, 6, 10, 12, 16, 22, 28, 30, 36, 40, 48, 52, 58, 66, 70, 72,
     78, 82, 90, 96, 100, 106, 112, 118, 120, 126, 132, 136, 138, 142, 148, 150,
     156, 160, 162, 166, 168]
    17460191094310681 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 37-tuple has diameter 168. -/
public theorem exact37 : IsLeast {D | UpperBound 37 D} 168 :=
  exactValue AdmissibleTupleSmall.lower37 upper37

/-- An admissible 38-tuple of diameter 176. -/
public theorem upper38 : UpperBound 38 176 := by
  exact produce
    [0, 6, 8, 14, 18, 20, 24, 30, 36, 38, 44, 50, 56, 60, 66, 74,
     78, 84, 86, 90, 98, 104, 108, 116, 120, 126, 128, 134, 140, 144, 146, 150,
     156, 164, 168, 170, 174, 176]
    10742755701482933 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 38-tuple has diameter 176. -/
public theorem exact38 : IsLeast {D | UpperBound 38 D} 176 :=
  exactValue AdmissibleTupleSmall.lower38 upper38

/-- An admissible 39-tuple of diameter 182. -/
public theorem upper39 : UpperBound 39 182 := by
  exact produce
    [0, 6, 14, 20, 24, 26, 30, 36, 42, 44, 50, 54, 62, 66, 72, 80,
     84, 86, 92, 96, 104, 110, 114, 120, 126, 132, 134, 140, 146, 150, 152, 156,
     162, 164, 170, 174, 176, 180, 182]
    1799025886272317 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 39-tuple has diameter 182. -/
public theorem exact39 : IsLeast {D | UpperBound 39 D} 182 :=
  exactValue AdmissibleTupleSmall.lower39 upper39

/-- An admissible 40-tuple of diameter 186. -/
public theorem upper40 : UpperBound 40 186 := by
  exact produce
    [0, 2, 6, 12, 20, 26, 30, 32, 36, 42, 48, 50, 56, 60, 68, 72,
     78, 86, 90, 92, 98, 102, 110, 116, 120, 126, 132, 138, 140, 146, 152, 156,
     158, 162, 168, 170, 176, 180, 182, 186]
    20348262152182661 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 40-tuple has diameter 186. -/
public theorem exact40 : IsLeast {D | UpperBound 40 D} 186 :=
  exactValue AdmissibleTupleSmall.lower40 upper40

/-- An admissible 41-tuple of diameter 188. -/
public theorem upper41 : UpperBound 41 188 := by
  exact produce
    [0, 2, 6, 12, 20, 26, 30, 32, 36, 42, 48, 50, 56, 60, 68, 72,
     78, 86, 90, 92, 98, 102, 110, 116, 120, 126, 132, 138, 140, 146, 152, 156,
     158, 162, 168, 170, 176, 180, 182, 186, 188]
    355364504865334661 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 41-tuple has diameter 188. -/
public theorem exact41 : IsLeast {D | UpperBound 41 D} 188 :=
  exactValue AdmissibleTupleSmall.lower41 upper41

/-- An admissible 42-tuple of diameter 196. -/
public theorem upper42 : UpperBound 42 196 := by
  exact produce
    [0, 4, 10, 12, 16, 22, 24, 30, 36, 40, 42, 46, 52, 54, 60, 64,
     66, 82, 84, 100, 102, 106, 112, 114, 120, 124, 126, 136, 142, 144, 150, 154,
     156, 162, 166, 172, 180, 184, 186, 190, 192, 196]
    864085845726203017 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 42-tuple has diameter 196. -/
public theorem exact42 : IsLeast {D | UpperBound 42 D} 196 :=
  exactValue AdmissibleTupleSmall.lower42 upper42

/-- An admissible 43-tuple of diameter 200. -/
public theorem upper43 : UpperBound 43 200 := by
  exact produce
    [0, 2, 12, 14, 18, 24, 32, 38, 42, 44, 48, 54, 60, 62, 68, 72,
     80, 84, 90, 98, 102, 104, 110, 114, 122, 128, 132, 138, 144, 150, 152, 158,
     164, 168, 170, 174, 180, 182, 188, 192, 194, 198, 200]
    5079134042124527069 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 43-tuple has diameter 200. -/
public theorem exact43 : IsLeast {D | UpperBound 43 D} 200 :=
  exactValue AdmissibleTupleSmall.lower43 upper43

/-- An admissible 44-tuple of diameter 210. -/
public theorem upper44 : UpperBound 44 210 := by
  exact produce
    [0, 10, 12, 22, 24, 28, 34, 42, 48, 52, 54, 58, 64, 70, 72, 78,
     82, 90, 94, 100, 108, 112, 114, 120, 124, 132, 138, 142, 148, 154, 160, 162,
     168, 174, 178, 180, 184, 190, 192, 198, 202, 204, 208, 210]
    22470991856130432289 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 44-tuple has diameter 210. -/
public theorem exact44 : IsLeast {D | UpperBound 44 D} 210 :=
  exactValue AdmissibleTupleSmall.lower44 upper44

/-- An admissible 45-tuple of diameter 212. -/
public theorem upper45 : UpperBound 45 212 := by
  exact produce
    [0, 2, 12, 14, 24, 26, 30, 36, 44, 50, 54, 56, 60, 66, 72, 74,
     80, 84, 92, 96, 102, 110, 114, 116, 122, 126, 134, 140, 144, 150, 156, 162,
     164, 170, 176, 180, 182, 186, 192, 194, 200, 204, 206, 210, 212]
    31254836753037862637 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 45-tuple has diameter 212. -/
public theorem exact45 : IsLeast {D | UpperBound 45 D} 212 :=
  exactValue AdmissibleTupleSmall.lower45 upper45

/-- An admissible 46-tuple of diameter 216. -/
public theorem upper46 : UpperBound 46 216 := by
  exact produce
    [0, 4, 6, 16, 18, 28, 30, 34, 40, 48, 54, 58, 60, 64, 70, 76,
     78, 84, 88, 96, 100, 106, 114, 118, 120, 126, 130, 138, 144, 148, 154, 160,
     166, 168, 174, 180, 184, 186, 190, 196, 198, 204, 208, 210, 214, 216]
    44398448137413334633 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 46-tuple has diameter 216. -/
public theorem exact46 : IsLeast {D | UpperBound 46 D} 216 :=
  exactValue AdmissibleTupleSmall.lower46 upper46

/-- An admissible 47-tuple of diameter 226. -/
public theorem upper47 : UpperBound 47 226 := by
  exact produce
    [0, 4, 6, 12, 16, 30, 34, 40, 42, 46, 52, 54, 60, 66, 70, 72,
     76, 82, 84, 90, 94, 96, 112, 114, 130, 132, 136, 142, 144, 150, 154, 156,
     166, 172, 174, 180, 184, 186, 192, 196, 202, 210, 214, 216, 220, 222, 226]
    1511841992212799697337 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 47-tuple has diameter 226. -/
public theorem exact47 : IsLeast {D | UpperBound 47 D} 226 :=
  exactValue AdmissibleTupleSmall.lower47 upper47

/-- An admissible 48-tuple of diameter 236. -/
public theorem upper48 : UpperBound 48 236 := by
  exact produce
    [0, 6, 8, 14, 18, 24, 26, 48, 50, 54, 56, 60, 66, 68, 74, 78,
     80, 84, 90, 96, 98, 104, 110, 116, 120, 126, 134, 138, 144, 150, 158, 164,
     168, 176, 180, 186, 188, 194, 200, 204, 206, 210, 216, 224, 228, 230, 234, 236]
    1512746356835387699093 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 48-tuple has diameter 236. -/
public theorem exact48 : IsLeast {D | UpperBound 48 D} 236 :=
  exactValue AdmissibleTupleSmall.lower48 upper48

/-- An admissible 49-tuple of diameter 240. -/
public theorem upper49 : UpperBound 49 240 := by
  exact produce
    [0, 4, 10, 12, 18, 22, 28, 30, 52, 54, 58, 60, 64, 70, 72, 78,
     82, 84, 88, 94, 100, 102, 108, 114, 120, 124, 130, 138, 142, 148, 154, 162,
     168, 172, 180, 184, 190, 192, 198, 204, 208, 210, 214, 220, 228, 232, 234, 238,
     240]
    1512746356835387699089 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 49-tuple has diameter 240. -/
public theorem exact49 : IsLeast {D | UpperBound 49 D} 240 :=
  exactValue AdmissibleTupleSmall.lower49 upper49

/-- An admissible 50-tuple of diameter 246. -/
public theorem upper50 : UpperBound 50 246 := by
  exact produce
    [0, 4, 6, 16, 30, 34, 36, 46, 48, 58, 60, 64, 70, 78, 84, 88,
     90, 94, 100, 106, 108, 114, 118, 126, 130, 136, 144, 148, 150, 156, 160, 168,
     174, 178, 184, 190, 196, 198, 204, 210, 214, 216, 220, 226, 228, 234, 238, 240,
     244, 246]
    188749819778494008673 (by decide +kernel) (by decide +kernel)

/-- The narrowest admissible 50-tuple has diameter 246. -/
public theorem exact50 : IsLeast {D | UpperBound 50 D} 246 :=
  exactValue AdmissibleTuple50.lower upper50

end LeapsInBounds.Proofs.AdmissibleTupleExact
