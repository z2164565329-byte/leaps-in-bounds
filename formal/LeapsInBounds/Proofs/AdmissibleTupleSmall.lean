module

public import LeapsInBounds.Statements.AdmissibleTuple
import all LeapsInBounds.Proofs.AdmissibleTuple50

/-!
# Diameters of admissible tuples through size 49

Reuse Luca Franco's search for the 50-tuple. The table of excluded classes
can stay at width 246. A shorter interval just starts with fewer bits set.
In particular the 38-tuple of diameter 176 and the 40-tuple of diameter
186 used for bounded gaps between primes cannot be shortened.
-/

open Finset LeapsInBounds.AdmissibleTuple LeapsInBounds.Proofs.AdmissibleTuple50

namespace LeapsInBounds.Proofs.AdmissibleTupleSmall

/-- A translate containing zero avoids one of the nonzero classes in every row. -/
private theorem misses {s : Finset ℕ} (ha : IsAdmissible s) (hz : 0 ∈ s) :
    ∀ row ∈ table, ∃ m ∈ row, ∀ x ∈ s, m.testBit x = false := by
  rw [table_eq]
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
  refine ⟨classMask (n + 1) c 246, List.mem_map.mpr
    ⟨c - 1, List.mem_range.mpr (by omega), ?_⟩, ?_⟩
  · rw [Nat.sub_add_cancel (by omega)]
  · intro x hx
    by_contra hb
    exact hn x hx (classMask_testBit (n + 1) c 246 x (by simpa using hb))

/-- Only the initial mask depends on the diameter. -/
private theorem lower {k d : ℕ} (hk : 0 < k) (hd : d ≤ 246)
    (check : search k 18 table (2 ^ d - 1) = false) : LowerBound k d := by
  intro s hcard ha
  have hne := card_pos.mp (hcard.symm ▸ hk : 0 < #s)
  obtain ⟨a, ha0, hle⟩ := exists_min s hne
  let t := s.image (· - a)
  have hzero : 0 ∈ t := mem_image.mpr ⟨a, ha0, Nat.sub_self _⟩
  have hsize : k ≤ #t := by
    change k ≤ #(s.image (· - a))
    rw [card_image_of_injOn, hcard]
    intro x hx y hy hxy
    change x - a = y - a at hxy
    have hx' := hle x hx
    have hy' := hle y hy
    omega
  have ht : IsAdmissible t := by
    intro p hp
    obtain ⟨r, hr⟩ := ha p hp
    refine ⟨r - a, fun u hu he ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hu
    rw [Nat.cast_sub (hle x hx)] at he
    exact hr x hx (sub_left_inj.mp he)
  refine ⟨a, ha0, ?_⟩
  by_contra! h
  have hlt (x : ℕ) (hx : x ∈ t) : x < d := by
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hx
    exact h y hy
  have hy := search_true k 18 t hsize (fun x hx ↦ by have := hlt x hx; omega)
    table (2 ^ d - 1) (fun x hx ↦ by
      rw [Nat.testBit_two_pow_sub_one]
      exact decide_eq_true (hlt x hx)) (misses ht hzero)
  exact Bool.false_ne_true (check.symm.trans hy)

/-- The diameter of an admissible 2-tuple is at least 2. -/
public theorem lower2 : LowerBound 2 2 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 3-tuple is at least 6. -/
public theorem lower3 : LowerBound 3 6 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 4-tuple is at least 8. -/
public theorem lower4 : LowerBound 4 8 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 5-tuple is at least 12. -/
public theorem lower5 : LowerBound 5 12 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 6-tuple is at least 16. -/
public theorem lower6 : LowerBound 6 16 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 7-tuple is at least 20. -/
public theorem lower7 : LowerBound 7 20 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 8-tuple is at least 26. -/
public theorem lower8 : LowerBound 8 26 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 9-tuple is at least 30. -/
public theorem lower9 : LowerBound 9 30 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 10-tuple is at least 32. -/
public theorem lower10 : LowerBound 10 32 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 11-tuple is at least 36. -/
public theorem lower11 : LowerBound 11 36 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 12-tuple is at least 42. -/
public theorem lower12 : LowerBound 12 42 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 13-tuple is at least 48. -/
public theorem lower13 : LowerBound 13 48 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 14-tuple is at least 50. -/
public theorem lower14 : LowerBound 14 50 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 15-tuple is at least 56. -/
public theorem lower15 : LowerBound 15 56 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 16-tuple is at least 60. -/
public theorem lower16 : LowerBound 16 60 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 17-tuple is at least 66. -/
public theorem lower17 : LowerBound 17 66 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 18-tuple is at least 70. -/
public theorem lower18 : LowerBound 18 70 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 19-tuple is at least 76. -/
public theorem lower19 : LowerBound 19 76 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 20-tuple is at least 80. -/
public theorem lower20 : LowerBound 20 80 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 21-tuple is at least 84. -/
public theorem lower21 : LowerBound 21 84 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 22-tuple is at least 90. -/
public theorem lower22 : LowerBound 22 90 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 23-tuple is at least 94. -/
public theorem lower23 : LowerBound 23 94 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 24-tuple is at least 100. -/
public theorem lower24 : LowerBound 24 100 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 25-tuple is at least 110. -/
public theorem lower25 : LowerBound 25 110 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 26-tuple is at least 114. -/
public theorem lower26 : LowerBound 26 114 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 27-tuple is at least 120. -/
public theorem lower27 : LowerBound 27 120 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 28-tuple is at least 126. -/
public theorem lower28 : LowerBound 28 126 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 29-tuple is at least 130. -/
public theorem lower29 : LowerBound 29 130 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 30-tuple is at least 136. -/
public theorem lower30 : LowerBound 30 136 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 31-tuple is at least 140. -/
public theorem lower31 : LowerBound 31 140 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 32-tuple is at least 146. -/
public theorem lower32 : LowerBound 32 146 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 33-tuple is at least 152. -/
public theorem lower33 : LowerBound 33 152 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 34-tuple is at least 156. -/
public theorem lower34 : LowerBound 34 156 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 35-tuple is at least 158. -/
public theorem lower35 : LowerBound 35 158 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 36-tuple is at least 162. -/
public theorem lower36 : LowerBound 36 162 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 37-tuple is at least 168. -/
public theorem lower37 : LowerBound 37 168 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 38-tuple is at least 176. -/
public theorem lower38 : LowerBound 38 176 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 39-tuple is at least 182. -/
public theorem lower39 : LowerBound 39 182 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 40-tuple is at least 186. -/
public theorem lower40 : LowerBound 40 186 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 41-tuple is at least 188. -/
public theorem lower41 : LowerBound 41 188 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 42-tuple is at least 196. -/
public theorem lower42 : LowerBound 42 196 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 43-tuple is at least 200. -/
public theorem lower43 : LowerBound 43 200 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 44-tuple is at least 210. -/
public theorem lower44 : LowerBound 44 210 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 45-tuple is at least 212. -/
public theorem lower45 : LowerBound 45 212 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 46-tuple is at least 216. -/
public theorem lower46 : LowerBound 46 216 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 47-tuple is at least 226. -/
public theorem lower47 : LowerBound 47 226 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 48-tuple is at least 236. -/
public theorem lower48 : LowerBound 48 236 :=
  lower (by decide) (by decide) (by decide +kernel)

/-- The diameter of an admissible 49-tuple is at least 240. -/
public theorem lower49 : LowerBound 49 240 :=
  lower (by decide) (by decide) (by decide +kernel)

end LeapsInBounds.Proofs.AdmissibleTupleSmall
