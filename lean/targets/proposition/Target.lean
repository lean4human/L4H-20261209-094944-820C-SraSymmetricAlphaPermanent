import Mathlib.Basic.Real.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Symmetric

open scoped BigOperators

/-- Sra's inverse M-matrix condition for a real matrix. -/
def SraSymmetricAlphaPermanent.InverseMMatrix {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ i j : Fin n, 0 ≤ A i j) ∧ IsUnit A.det ∧
    ∀ i j : Fin n, i ≠ j → A⁻¹ i j ≤ 0

/-- Symmetry after similarity by a positive diagonal matrix. -/
def SraSymmetricAlphaPermanent.Symmetrizable {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ δ : Fin n → ℝ, (∀ i : Fin n, 0 < δ i) ∧
    (Matrix.diagonal δ * A * Matrix.diagonal (fun i => (δ i)⁻¹)).IsSymm

/-- Equation (3.1), counting the nontrivial cycles and the fixed points. -/
noncomputable def SraSymmetricAlphaPermanent.alphaPermanent {ι : Type*}
    [Fintype ι] [DecidableEq ι] (α : ℝ) (H : Matrix ι ι ℝ) : ℝ :=
  ∑ π : Equiv.Perm ι,
    α ^ (π.cycleType.card + (Finset.univ.filter (fun i => π i = i)).card) *
      ∏ i : ι, H i (π i)

/-- The α-permanent on the principal submatrix indexed by `S`. -/
noncomputable def SraSymmetricAlphaPermanent.principalAlphaPermanent {n : ℕ}
    (α : ℝ) (A : Matrix (Fin n) (Fin n) ℝ) (S : Finset (Fin n)) : ℝ :=
  alphaPermanent α (A.submatrix (fun i : S => (i : Fin n)) (fun i : S => (i : Fin n)))

open SraSymmetricAlphaPermanent

/-- The universal affirmative assertion in Sra's Section 4(b). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → ∀ A : Matrix (Fin n) (Fin n) ℝ,
    InverseMMatrix A → Symmetrizable A →
    ∀ α : ℝ, 0 < α → α ≠ (1 / 2 : ℝ) → α ≠ 1 →
    ∀ S T : Finset (Fin n),
      principalAlphaPermanent α A S * principalAlphaPermanent α A T ≤
        principalAlphaPermanent α A (S ∪ T) * principalAlphaPermanent α A (S ∩ T)
