import Mathlib

open PowerSeries

noncomputable def hannaA338632Tail (A : PowerSeries ℚ) : ℕ → ℕ → PowerSeries ℚ
  | _, 0 => A
  | j, r + 1 => A - ((2 * j + 1 : ℚ) • X) * (hannaA338632Tail A (j + 1) r)⁻¹

def hannaA338632IsGF (A : PowerSeries ℚ) : Prop :=
  ∀ n : ℕ, ∃ R : ℕ, ∀ r : ℕ, R ≤ r → coeff n (hannaA338632Tail A 0 r) = coeff n (1 : PowerSeries ℚ)

def wishpool_target_prop : Prop :=
  (∃ A, hannaA338632IsGF A) ∧ ∀ A, hannaA338632IsGF A → ∀ n : ℕ, 2 ≤ n → ∃ m : ℤ, coeff n A = m ∧ m % 4 = 2
