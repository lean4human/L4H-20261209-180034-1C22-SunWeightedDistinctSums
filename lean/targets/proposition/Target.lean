import Mathlib.Algebra.CharP.Basic
import Mathlib.Data.ENat.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fin.Tuple.Embedding

open scoped BigOperators

/-- The prime characteristic of F, with infinity in characteristic zero. -/
noncomputable def SunWeightedDistinctSums.pF (F : Type) [Field F] : ℕ∞ :=
  if ringChar F = 0 then ⊤ else (ringChar F : ℕ∞)

/-- The image of the ordered selections of n distinct members of A. -/
noncomputable def SunWeightedDistinctSums.weightedDistinctSums {F : Type}
    [Field F] [DecidableEq F] (A : Finset F) (n : ℕ) : Finset F :=
  (Finset.univ : Finset (Fin n ↪ A)).image
    (fun a => ∑ k : Fin n, ((k : ℕ) + 1 : F) * (a k : F))

def SunWeightedDistinctSums.sunBound (m n : ℕ) : ℕ :=
  (m - n) * (n * (n + 1) / 2) + n * (n ^ 2 - 1) / 6 + 1

/-- Sun's Conjecture 4.9, arXiv:1811.10503v6, equations (4.8) and (4.9). -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [DecidableEq F] (n : ℕ),
    1 ≤ n → (n : ℕ∞) + 1 < SunWeightedDistinctSums.pF F →
    ∀ A : Finset F, n + (if n = 3 then 1 else 0) ≤ A.card →
      min (SunWeightedDistinctSums.pF F) (SunWeightedDistinctSums.sunBound A.card n : ℕ∞) ≤
        ((SunWeightedDistinctSums.weightedDistinctSums A n).card : ℕ∞)
