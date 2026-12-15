module

public import FPP3.Braids.MismatchIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quantitative estimate for conditional-product replacement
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem matched_expectation {Ω Ω₀ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω₀]
    {P : Measure Ω} {Q : Measure Ω₀} {G : Ω → Ω₀} {F : Ω₀ → ℝ}
    (h : MeasurePreserving G P Q) (hm : Measurable F) :
    (∫ x, F (G x) ∂P) = ∫ y, F y ∂Q := by
  have hh := integral_map (μ:=P) h.measurable.aemeasurable hm.aestronglyMeasurable
  rw [h.map_eq] at hh
  exact hh.symm

theorem TransferOn.estimate (h : TransferOn N j D₀ L₀ M₀ ν) (ht : 0 ≤ T)
    (hl : Measurable L₀) (hm : Measurable M₀) (hu : Measurable U₀)
    (hi : Integrable L₀ (ν : Measure RationalField)) (hj : Integrable M₀ (hatCopies ν N j))
    (hk : Integrable (fun X => (U₀ X)^2) (ν : Measure RationalField))
    (hb : ∀ᵐ X ∂(ν : Measure RationalField), |L₀ X| ≤ U₀ X)
    (hb' : ∀ᵐ z ∂hatCopies ν N j, |M₀ z| ≤ U₀ z.2 + U₀ z.1) :
    T * |(∫ X, L₀ X ∂(ν : Measure RationalField)) - ∫ z, M₀ z ∂hatCopies ν N j| ≤
      9*T^2 * (ν : Measure RationalField).real {X | ¬D₀ X} +
        3*(∫ X, (U₀ X)^2 ∂(ν : Measure RationalField)) := by
  obtain ⟨Q,hq,he⟩ := h
  let : IsProbabilityMeasure Q := hq.probability
  have h₁ : Measurable (fun z : FieldTriple => L₀ z.1) := hl.comp measurable_fst
  have h₂ : Measurable (fun z : FieldTriple => M₀ z.2) := hm.comp measurable_snd
  have h₃ : Measurable (fun X => (U₀ X)^2) := hu.pow_const 2
  have hh := mismatch_integral (A:=fun z : FieldTriple => U₀ z.1)
    (B:=fun z => U₀ z.2.2) (C:=fun z => U₀ z.2.1) h₁ h₂
    (hq.1.integrable_comp_of_integrable hi) (hq.2.integrable_comp_of_integrable hj)
    (hq.1.integrable_comp_of_integrable hk) (hq.right.integrable_comp_of_integrable hk)
    (hq.left.integrable_comp_of_integrable hk) ht
    ((hq.1.quasiMeasurePreserving.ae hb).and (hq.2.quasiMeasurePreserving.ae hb'))
  rw [matched_expectation hq.1 hl,matched_expectation hq.2 hm,matched_expectation hq.1 h₃,
    matched_expectation hq.right h₃,matched_expectation hq.left h₃] at hh
  exact hh.trans ((add_le_add (mul_le_mul_of_nonneg_right (hq.mismatch he)
    (by positivity : 0 ≤ 3*T^2)) le_rfl).trans_eq (by ring))

end FPP3
