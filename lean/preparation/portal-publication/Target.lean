import Mathlib

def fkTraceSum {K : Type} [Field K] (q j : ℕ) (x : K) : K :=
  Finset.sum (Finset.range j) (fun i => x ^ (q ^ i))

def fkQuestionSixOne {K : Type} [Field K] (q m : ℕ) (x : K) : K :=
  fkTraceSum q 1 x + (fkTraceSum q m x) ^ (q ^ m) +
    fkTraceSum q (2 * m) x * (fkTraceSum q m x) ^ (q - 1)

def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] (h m : ℕ),
    2 ≤ h → 0 < m →
    Fintype.card K = (2 ^ h) ^ (2 * m) →
    (Function.Bijective (fkQuestionSixOne (K := K) (2 ^ h) m) ↔
      (h = 2 ∧ 4 ∣ 2 * m) ∨ (2 * m = 4 ∧ h % 4 ≠ 3))
