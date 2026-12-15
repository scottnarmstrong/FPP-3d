module

public import FPP3.Braids.SignedPathIntegral
public import FPP3.Braids.PersistentMeshGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed integral has a positive total expectation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}
variable {P₁ : RationalField → RationalTrajectory}


theorem signed_mesh_integral (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) :
    (∫ X, ∑ j ∈ Finset.range (N+1), signedPathIntegral N j ℓ p e₀ P₀ P₁ X
      ∂(ν : Measure RationalField)) =
      2 * ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ p e₀ P₁ := by
  have hi (j : ℕ) (hj : j ∈ Finset.range (N+1)) :=
    signedPath_integrable hw hw' hν hℓ he hN (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
  rw [integral_finsetSum _ hi,Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ hj => signedPath_mean hw hw' hν hℓ he hN
    (Nat.le_of_lt_succ (Finset.mem_range.mp hj))

theorem MeshGap.signed_integral (h : MeshGap ν e₀ s t ε ℓ N)
    (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ r ∈ Ioo s t, ∃ P₀ P₁, Optimum ν ℓ 0 P₀ ∧ Optimum ν ℓ (r • e₀) P₁ ∧
      2*ε < ∫ X, ∑ j ∈ Finset.range (N+1), signedPathIntegral N j ℓ (r • e₀) e₀ P₀ P₁ X
        ∂(ν : Measure RationalField) := by
  obtain ⟨r,hr,W₁,hw₁,hh⟩ := h.witness hν
  obtain ⟨W₀,hm,hw⟩ := free_optimizer_measurable hν h.1 0
  have hw₀ : Optimum ν ℓ 0 W₀ := ⟨hm,hw⟩
  refine ⟨r,hr,W₀,W₁,hw₀,hw₁,?_⟩
  rw [signed_mesh_integral hw₀ hw₁ hν h.1 he h.2.1]
  exact mul_lt_mul_of_pos_left hh (by norm_num)

end FPP3
