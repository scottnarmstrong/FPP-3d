module

public import FPP3.Braids.PriceFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability tests measurable in the price and the interior field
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
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}
variable {g₀ : BraidSlice} {z₀ z₁ : PriceTrial}
variable {C₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {g₁ : RationalField → BraidSlice}


theorem priceFailure_product (hab : a < b) (hB : B ≤ D) (H τ₀ δ ℓ : ℝ)
    (hg : @Measurable _ _ (exteriorInfo a b E) _ g₁) :
    MeasurableSet[(exteriorInfo a b E).prod (interiorInfo a b (closedBall 0 D))]
      {z : RationalField × RationalField | priceFailure a b B D H τ₀ δ ℓ z.2 (g₁ z.1)} := by
  let M := interiorInfo a b (closedBall 0 D)
  let : MeasurableSpace (RationalField × RationalField) := (exteriorInfo a b E).prod M
  have h₁ : @Measurable (RationalField × RationalField) RationalField
      ((exteriorInfo a b E).prod M) (exteriorInfo a b E) Prod.fst := @measurable_fst _ _ (exteriorInfo a b E) M
  have h₂ : @Measurable (RationalField × RationalField) RationalField
      ((exteriorInfo a b E).prod M) M Prod.snd := @measurable_snd _ _ (exteriorInfo a b E) M
  exact priceFailure_measurable hab hB H τ₀ δ ℓ (Z₁ := Prod.snd) (fun _ h => h₂ h)
    (hg.comp h₁)

theorem priceFailure_diagonal (hab : a < b) (hB : B ≤ D) (H τ₀ δ ℓ : ℝ)
    (hg : Measurable g₁) :
    MeasurableSet {X | priceFailure a b B D H τ₀ δ ℓ X (g₁ X)} :=
  priceFailure_measurable hab hB H τ₀ δ ℓ (Z₁ := id)
    (fun _ h => interiorInfo_le _ _ _ _ h) hg

theorem priceFailure_bound (hν : PerturbationLaw ν) (hab : a ≤ b) (hℓ : 0 < ℓ)
    (h : (ν : Measure RationalField).real {X | ¬ PriceStable X a b g₀ B D H τ₀ δ ℓ} ≤ ε) :
    (ν : Measure RationalField).real {X | priceFailure a b B D H τ₀ δ ℓ X g₀} ≤ ε := by
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans h
  filter_upwards [hν.1] with X hX
  exact (priceFailure_iff hX.2.1 hab hℓ).mp

theorem priceFailure_sections (hab : a < b) (hB : B ≤ D)
    (hi : Indep (interiorInfo a b (closedBall 0 D)) (exteriorInfo a b E) (ν : Measure RationalField))
    (hg : @Measurable _ _ (exteriorInfo a b E) _ g₁) (hA : MeasurableSet[(exteriorInfo a b E)] A)
    (hε : 0 ≤ ε)
    (h : ∀ g₀ : BraidSlice,
      (ν : Measure RationalField).real {X | priceFailure a b B D H τ₀ δ ℓ X g₀} ≤ ε) :
    (ν : Measure RationalField).real {X | X ∈ A ∧ priceFailure a b B D H τ₀ δ ℓ X (g₁ X)} ≤
      ε * (ν : Measure RationalField).real A :=
  independent_info_sections (exteriorInfo_le _ _ _) (interiorInfo_le _ _ _) hi.symm hA
    (priceFailure_product hab hB H τ₀ δ ℓ hg) hε (fun x => h (g₁ x))

end FPP3
