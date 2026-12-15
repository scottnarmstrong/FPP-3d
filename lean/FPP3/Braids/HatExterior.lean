module

public import FPP3.Braids.StrictIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The entire observed time exterior is fixed under the coupled shift
-/

@[expose] public section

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


noncomputable def hatExterior (N j : ℕ) (X : RationalField) : RationalField × RationalField :=
  (restrictRational 0 (hatTime N (j-1)) X,restrictRational (hatTime N (j+1)) 1 X)

theorem hatExterior_measurable (N j : ℕ) : Measurable (hatExterior N j) :=
  (restrictRational_continuous _ _).measurable.prodMk (restrictRational_continuous _ _).measurable

theorem HatRelation.exterior (hh : HatRelation N j e₀ θ X Y) :
    hatExterior N j X = hatExterior N j Y := Prod.ext hh.1 hh.2.2.2

@[instance_reducible]
noncomputable def hatExteriorInfo (N j : ℕ) : MeasurableSpace RationalField :=
  MeasurableSpace.comap (hatExterior N j) inferInstance

theorem hatExterior_shiftInfo (N j : ℕ) (e₀ : BraidSpace) :
    hatExteriorInfo N j ≤ shiftInfo (HatRelation N j e₀) := by
  rintro _ ⟨A,ha,rfl⟩
  refine ⟨hatExterior_measurable N j ha,fun _ _ _ h => ?_⟩
  rw [mem_preimage,mem_preimage,h.exterior]

theorem hatExterior_fixed {F : RationalField → ℝ} (hf : Measurable[hatExteriorInfo N j] F)
    (e₀ : BraidSpace) : ShiftFixed (HatRelation N j e₀) F := by
  intro θ X Y he
  obtain ⟨A,_,ha⟩ := hf (measurableSet_singleton (F X))
  have hm : hatExterior N j X ∈ A := show X ∈ hatExterior N j ⁻¹' A from
    ha.symm ▸ (show X ∈ F ⁻¹' {F X} from rfl)
  rw [he.exterior] at hm
  have hh : Y ∈ F ⁻¹' {F X} := ha ▸ (show Y ∈ hatExterior N j ⁻¹' A from hm)
  exact (show F Y = F X from hh).symm

theorem Optimum.hat_centered (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N)
    {A : Set RationalField} (ha : MeasurableSet[hatExteriorInfo N j] A)
    {F : RationalField → ℝ} (hf : Measurable[hatExteriorInfo N j] F)
    (hi : Integrable F (ν : Measure RationalField)) :
    (∫ X in A ∩ {X | freeMinimum X ℓ p ≤ F X}, hatDot N j ℓ p e₀ (P₀ X)
      ∂(ν : Measure RationalField)) = 0 :=
  (hw.tangent hν hℓ he hN hj).centered (coupled_hats hν hN hj e₀)
    (hatExterior_shiftInfo N j e₀ A ha)
    (hf.mono (hatExterior_measurable N j).comap_le le_rfl) hi (hatExterior_fixed hf e₀)

end FPP3
