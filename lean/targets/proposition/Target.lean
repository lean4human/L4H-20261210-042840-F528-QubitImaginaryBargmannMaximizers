import Mathlib

open Matrix

/-- Ordered trace of the pure-state projectors, as in Definition 3.1. -/
noncomputable def BargmannImaginaryMaximizersTarget.invariant {n : ℕ} (Ψ : Fin n → Fin 2 → ℂ) : ℂ :=
  ((List.ofFn fun j => (fun ψ : Fin 2 → ℂ => Matrix.vecMulVec ψ (star ψ)) (Ψ j)).prod).trace

/-- The sharp upper bound on the imaginary part, from Corollary 5.5 and Eq. (5.7). -/
noncomputable def BargmannImaginaryMaximizersTarget.tau (n : ℕ) : ℝ :=
  Real.cos (Real.pi / n) ^ n / Real.cos (Real.pi / (2 * (n - 1 : ℝ))) ^ (n - 1)

/-- The representative of the maximizing orbit, indexed from zero. -/
noncomputable def BargmannImaginaryMaximizersTarget.representative (n : ℕ) (j : Fin n) : Fin 2 → ℂ :=
  let t : ℝ := (1 - Real.tan (Real.pi / (2 * (n - 1 : ℝ))) / Real.tan (Real.pi / n)) / 2
  ![(Real.sqrt (1 - t) : ℂ), (Real.sqrt t : ℂ) * Complex.exp (2 * Real.pi * Complex.I * j / n)]

/-- The complete classification asked for on p. 26 of arXiv:2601.01858v2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ Ψ : Fin n → Fin 2 → ℂ, (∀ j, (star (Ψ j) ⬝ᵥ Ψ j = 1)) →
    ((BargmannImaginaryMaximizersTarget.invariant Ψ).im = BargmannImaginaryMaximizersTarget.tau n ↔
      ∃ U ∈ Matrix.unitaryGroup (Fin 2) ℂ, ∃ η : Fin n → ℂ, (∀ j, ‖η j‖ = 1) ∧
        ∀ j, Ψ j = η j • (U *ᵥ BargmannImaginaryMaximizersTarget.representative n j))
