import Mathlib

open scoped BigOperators

noncomputable def A401496.riordanGraph (n : ℕ) (g f : (PowerSeries (ZMod 2))) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun i j =>
    j.val < i.val ∧ PowerSeries.coeff (i.val - 1) (g * f ^ j.val) = 1

def A401496.IsLabeledRiordan {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ g f : (PowerSeries (ZMod 2)), PowerSeries.constantCoeff f = 0 ∧ G = A401496.riordanGraph n g f

def A401496.ComplementCompatible (n : ℕ) :=
  {G : SimpleGraph (Fin n) // A401496.IsLabeledRiordan G ∧ A401496.IsLabeledRiordan Gᶜ}

noncomputable def A401496.a (n : ℕ) : ℕ := Nat.card (A401496.ComplementCompatible n)

def A401496.a001651 (i : ℕ) : ℕ := i + i / 2 + 1

def A401496.a113836 (m : ℕ) : ℕ :=
  ∑ i ∈ Finset.range m, 2 ^ (A401496.a001651 i - 1)

noncomputable def A401496.ogf : PowerSeries ℚ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (A401496.a n : ℚ)

noncomputable def A401496.conjecturedOGF : PowerSeries ℚ :=
  let X : PowerSeries ℚ := PowerSeries.X
  X * (1 - 2 * X) * (1 + 3 * X) *
    PowerSeries.invOfUnit ((1 - X) * (1 - 8 * X ^ 2)) 1

def wishpool_target_prop : Prop :=
  A401496.a 1 = 1 ∧ A401496.a 2 = 2 ∧
  (∀ n : ℕ, 3 ≤ n → (A401496.a n : ℤ) = 8 * (A401496.a (n - 2) : ℤ) - 4) ∧
  (∀ n : ℕ, 1 ≤ n →
    (A401496.a (n + 1) : ℤ) - (A401496.a n : ℤ) = (2 : ℤ) ^ (3 * (n - 1) / 2)) ∧
  (∀ n : ℕ, 1 ≤ n →
    A401496.a n = 1 + ∑ k ∈ Finset.range (n - 1), 2 ^ (3 * k / 2)) ∧
  (∀ n : ℕ, 2 ≤ n → A401496.a n = A401496.a113836 (n - 1) + 1) ∧
  (∀ k : ℕ, 1 ≤ k →
    (A401496.a (2 * k) : ℚ) = (10 * (8 : ℚ) ^ (k - 1) + 4) / 7) ∧
  (∀ k : ℕ, (A401496.a (2 * k + 1) : ℚ) = (3 * (8 : ℚ) ^ k + 4) / 7) ∧
  A401496.ogf = A401496.conjecturedOGF
