import Mathlib

open Matrix
open scoped Matrix ComplexOrder

/-- A unitarily invariant norm on complex square matrices. -/
structure ZhangLiRankOneNorm (n : ℕ) where
  N : Matrix (Fin n) (Fin n) ℂ → ℝ
  nonneg : ∀ X, 0 ≤ N X
  eq_zero_iff : ∀ X, N X = 0 ↔ X = 0
  add_le : ∀ X Y, N (X + Y) ≤ N X + N Y
  smul_eq : ∀ (c : ℂ) X, N (c • X) = ‖c‖ * N X
  unitary_invariant : ∀ U V X, U ∈ Matrix.unitaryGroup (Fin n) ℂ →
    V ∈ Matrix.unitaryGroup (Fin n) ℂ → N (U * X * V) = N X

/-- Problem 3 in the rank-at-most-one case, including attainment. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : Matrix (Fin n) (Fin n) ℂ), G.rank ≤ 1 → ∀ ν : ZhangLiRankOneNorm n,
    ∃ σ : Equiv.Perm (Fin n),
      (∀ τ : Equiv.Perm (Fin n),
        ν.N ((σ.permMatrix ℂ) ⊙ G) ≤ ν.N ((τ.permMatrix ℂ) ⊙ G)) ∧
      (∀ W : Matrix (Fin n) (Fin n) ℂ, IsUnit W.det →
        ν.N ((σ.permMatrix ℂ) ⊙ G) ^ 2 ≤ ν.N (W ⊙ G) * ν.N (W⁻¹ ⊙ Gᵀ)) ∧
      ν.N ((σ.permMatrix ℂ) ⊙ G) * ν.N ((σ.permMatrix ℂ)⁻¹ ⊙ Gᵀ) =
        ν.N ((σ.permMatrix ℂ) ⊙ G) ^ 2
