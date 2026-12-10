import Mathlib.Data.Nat.Choose.Sum

open Finset

/-- Coefficients of the two recursively generated polynomials.
Stage zero represents the initial values u(1,x) = v(1,x) = 1. -/
def SchulteA208342.coefficientPair : Nat -> (Nat -> Nat) × (Nat -> Nat)
  | 0 => (fun i => if i = 0 then 1 else 0, fun i => if i = 0 then 1 else 0)
  | n + 1 =>
      (fun i =>
        (SchulteA208342.coefficientPair n).1 i +
          if i = 0 then 0 else (SchulteA208342.coefficientPair n).2 (i - 1),
       fun i =>
        if i = 0 then 0
        else (SchulteA208342.coefficientPair n).1 (i - 1) +
          (SchulteA208342.coefficientPair n).2 (i - 1))

/-- Coefficients of the first polynomial in the pair. -/
def SchulteA208342.u (n i : Nat) : Nat :=
  (SchulteA208342.coefficientPair (n - 1)).1 i

/-- Entry in row n and column k, with both indices starting at one. -/
def SchulteA208342.T (n k : Nat) : Nat := SchulteA208342.u n (k - 1)

def wishpool_target_prop : Prop :=
  forall n k : Nat, 0 < k -> k <= n ->
    SchulteA208342.T n k =
      ∑ j ∈ range ((k - 1) / 2 + 1),
        Nat.choose (k - 1 - j) j * Nat.choose (n - k + j) j
