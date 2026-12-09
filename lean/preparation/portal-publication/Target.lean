import Mathlib

open scoped BigOperators Matrix ComplexOrder Matrix.Norms.L2Operator

/- Definitions adapted from TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
   D5/S3/Quantum/Measurements/MitraUnsharpnessWhiteNoiseRefutation.lean -/

/-- A finite qubit POVM consists of positive semidefinite effects summing to the identity. -/
def MitraWhiteNoise.IsPOVM {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  (∀ i, (A i).PosSemidef) ∧ ∑ i, A i = 1

noncomputable def MitraWhiteNoise.opNorm (M : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  ‖(Matrix.toEuclideanCLM (𝕜 := ℂ) (n := Fin 2)) M‖

noncomputable def MitraWhiteNoise.X {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  ∑ i, MitraWhiteNoise.opNorm (A i) • A i

noncomputable def MitraWhiteNoise.xMin
    (M : Matrix (Fin 2) (Fin 2) ℂ)
    (hM : M.IsHermitian) : ℝ :=
  min (hM.eigenvalues 0) (hM.eigenvalues 1)

open MitraWhiteNoise (IsPOVM opNorm X xMin)

private theorem mitraWhiteNoise_X_isHermitian {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (hA : IsPOVM A) :
    (X A).IsHermitian := by
  change
    (∑ i : Fin n, opNorm (A i) • A i)ᴴ =
      ∑ i : Fin n, opNorm (A i) • A i
  rw [Matrix.conjTranspose_sum]
  apply Finset.sum_congr rfl
  intro i hi
  exact
    ((hA.1 i).isHermitian.smul
      (IsSelfAdjoint.all (opNorm (A i)))).eq

noncomputable def MitraWhiteNoise.sigma1 {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (hA : IsPOVM A) : ℝ :=
  xMin (X A) (mitraWhiteNoise_X_isHermitian A hA) - 1 / (n : ℝ)

noncomputable def MitraWhiteNoise.sigma2 {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (hA : IsPOVM A) : ℝ :=
  (∑ i, opNorm (A i)) / (n : ℝ) -
    xMin (X A) (mitraWhiteNoise_X_isHermitian A hA)

noncomputable def MitraWhiteNoise.sigma1Prime {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (Matrix.trace (X A)).re / 2 - 1 / (n : ℝ)

noncomputable def MitraWhiteNoise.sigma2Prime {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (∑ i, opNorm (A i)) / (n : ℝ) -
    (Matrix.trace (X A)).re / 2

noncomputable def MitraWhiteNoise.E {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  opNorm (1 - X A)

noncomputable def MitraWhiteNoise.EPrime {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (Matrix.trace
    (((1 / 2 : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)) *
      (1 - X A))).re

noncomputable def MitraWhiteNoise.noisy {n : ℕ}
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (l : ℝ) : Fin n → Matrix (Fin 2) (Fin 2) ℂ :=
  fun i =>
    l • A i + ((1 - l) / (n : ℝ)) •
      (1 : Matrix (Fin 2) (Fin 2) ℂ)

open MitraWhiteNoise (sigma1 sigma2 sigma1Prime sigma2Prime E EPrime noisy)

/-- Mitra, arXiv:2201.02578v3, § IV.B, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n →
    ∀ (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
      (hA : IsPOVM A),
      sigma2 A hA ≤ sigma1 A hA ∧
      sigma2Prime A ≤ sigma1Prime A ∧
      (∀ l : ℝ, l ∈ Set.Icc 0 1 →
        E A ≤ E (noisy A l)) ∧
      (∀ l : ℝ, l ∈ Set.Icc 0 1 →
        EPrime A ≤ EPrime (noisy A l))
