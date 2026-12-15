module

public import FPP3.Braids.InteriorIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform conditional estimates by integration over independent sections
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}


theorem independent_sections {U V : Type*} [MeasurableSpace U] [MeasurableSpace V]
    [IsProbabilityMeasure P] {Z₁ : Ω → U} {Z₂ : Ω → V}
    (h₁ : Measurable Z₁) (h₂ : Measurable Z₂) (hi : IndepFun Z₁ Z₂ P)
    {A : Set U} (hA : MeasurableSet A) {S : Set (U × V)} (hS : MeasurableSet S)
    (hε : 0 ≤ ε) (h : ∀ x, P.real {ω | (x,Z₂ ω) ∈ S} ≤ ε) :
    P.real {ω | Z₁ ω ∈ A ∧ (Z₁ ω,Z₂ ω) ∈ S} ≤ ε * P.real (Z₁ ⁻¹' A) := by
  let E := Prod.fst ⁻¹' A ∩ S
  have he : MeasurableSet E := (measurable_fst hA).inter hS
  have hp (x : U) : P.map Z₂ (Prod.mk x ⁻¹' E) ≤ A.indicator (fun _ => ENNReal.ofReal ε) x := by
    by_cases hx : x ∈ A
    · rw [indicator_of_mem hx]
      refine (measure_mono (preimage_mono inter_subset_right)).trans ?_
      rw [Measure.map_apply h₂ (measurable_prodMk_left hS)]
      exact (ENNReal.ofReal_toReal (measure_ne_top P _)).symm.trans_le
        (ENNReal.ofReal_le_ofReal (h x))
    have hh : Prod.mk x ⁻¹' E = ∅ := by
      ext z
      simp [E,hx]
    rw [hh,measure_empty]
    exact zero_le
  have hm : P {ω | Z₁ ω ∈ A ∧ (Z₁ ω,Z₂ ω) ∈ S} ≤ ENNReal.ofReal ε * P (Z₁ ⁻¹' A) := by
    change P ((fun ω => (Z₁ ω,Z₂ ω)) ⁻¹' E) ≤ _
    rw [← Measure.map_apply (h₁.prodMk h₂) he,
      hi.map_prod_eq_prod_map_map h₁.aemeasurable h₂.aemeasurable,Measure.prod_apply he]
    refine (lintegral_mono hp).trans_eq ?_
    rw [lintegral_indicator hA,setLIntegral_const,Measure.map_apply h₁ hA]
  refine (ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top
    (measure_ne_top P _)) hm).trans_eq ?_
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal hε]
  rfl

theorem independent_info_sections {Ω : Type*} {M₁ M₂ : MeasurableSpace Ω}
    [m : MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (h₁ : M₁ ≤ m) (h₂ : M₂ ≤ m) (hi : Indep M₁ M₂ P)
    {A : Set Ω} (hA : MeasurableSet[M₁] A) {S : Set (Ω × Ω)}
    (hS : MeasurableSet[M₁.prod M₂] S)
    (hε : 0 ≤ ε) (h : ∀ x, P.real {ω | (x,ω) ∈ S} ≤ ε) :
    P.real {ω | ω ∈ A ∧ (ω,ω) ∈ S} ≤ ε * P.real A := by
  have h₁' : @Measurable Ω Ω m M₁ id := fun _ h => h₁ _ h
  have h₂' : @Measurable Ω Ω m M₂ id := fun _ h => h₂ _ h
  refine @independent_sections ε Ω m P Ω Ω M₁ M₂ _ id id h₁' h₂' ?_ _ hA _ hS hε h
  simpa only [IndepFun,Kernel.IndepFun,Indep,MeasurableSpace.comap_id] using hi

end FPP3
