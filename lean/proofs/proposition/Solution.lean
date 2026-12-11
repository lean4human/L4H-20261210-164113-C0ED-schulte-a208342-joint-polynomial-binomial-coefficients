-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Invariants.JointPolynomialPairBinomialCoefficients

open D5.S1.Recurrence.Invariants.JointPolynomialPairBinomialCoefficients

theorem wishpool_solution : wishpool_target_prop := by
  intro n k hk hkn
  have hpair : ∀ m : Nat,
      SchulteA208342.coefficientPair m = coefficientPair m := by
    intro m
    induction m with
    | zero => rfl
    | succ m ih =>
      simp only [SchulteA208342.coefficientPair, coefficientPair, ih]
  simpa only [SchulteA208342.T, SchulteA208342.u, T, u, hpair] using
    schulte_a208342 n k hk hkn
