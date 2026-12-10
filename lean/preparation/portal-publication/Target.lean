import Mathlib

open scoped BigOperators Matrix
open Matrix

/-- A finite continuous-time Markov generator in the column convention. -/
def SteadyStateBlock.IsMarkovGenerator {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ i j, i ≠ j → 0 ≤ M i j) ∧ ∀ j, ∑ i, M i j = 0

/-- The steady-state block conjecture for real orthogonal commuting symmetries. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (L U : Matrix (Fin N) (Fin N) ℝ) (p : Fin N → ℝ),
    SteadyStateBlock.IsMarkovGenerator L →
    U ∈ Matrix.orthogonalGroup (Fin N) ℝ →
    U * L = L * U →
    ((∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1) →
    L *ᵥ p = 0 →
    ∀ (d : ℕ) (V : Matrix (Fin N) (Fin d) ℝ) (u : ℝ),
      Vᵀ * V = 1 →
      L * V = V * (Vᵀ * L * V) →
      U * V = u • V →
      (∀ x, U *ᵥ x = u • x → ∃ c, V *ᵥ c = x) →
      (∃ c, V *ᵥ c = p) →
      (∀ X : Matrix (Fin d) (Fin d) ℂ,
        X ∈ Matrix.unitaryGroup (Fin d) ℂ →
        X * (Vᵀ * L * V).map Complex.ofReal = (Vᵀ * L * V).map Complex.ofReal * X →
        ∃ μ : ℂ, X = μ • (1 : Matrix (Fin d) (Fin d) ℂ)) →
      ∃ (S : Matrix (Fin d) (Fin d) ℂ) (B : Matrix (Fin d) (Fin d) ℝ),
        IsUnit S ∧ SteadyStateBlock.IsMarkovGenerator B ∧
        S⁻¹ * (Vᵀ * L * V).map Complex.ofReal * S = B.map Complex.ofReal
