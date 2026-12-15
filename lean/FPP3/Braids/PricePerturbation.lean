module

public import FPP3.Braids.ShiftComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quantitative perturbation inequality for two adjacent slabs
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


def PerturbationLaw (ν : ProbabilityMeasure RationalField) : Prop :=
  (∀ᵐ X ∂(ν : Measure RationalField), RegularField X) ∧
  RationalStationary ν ∧ RationalShearInvariant ν ∧ RationalIndependent ν

theorem ScaledModel.perturbation (hν : ScaledModel ν ρ) : PerturbationLaw ν :=
  ⟨hν.1,hν.2.1,hν.2.2.1,hν.2.2.2.1⟩

theorem InterpolatedLimit.perturbation (hν : InterpolatedLimit ν) : PerturbationLaw ν :=
  ⟨hν.regular,hν.1.2.2.2.1,hν.1.2.2.2.2.1,hν.1.2.2.2.2.2.1⟩

theorem priceSpread_le_cut (hν : PerturbationLaw ν) (ha : a ≤ u) (hb : u ≤ b)
    (hG : LocalPrice a b G) (hL : LocalPrice a b L₀)
    (hg : Continuous G) (hl : Continuous L₀) (hτ : 0 < τ₀) (B D κ : ℝ) :
    (ν : Measure RationalField).real (priceSpread a b G L₀ B D τ₀ κ) ≤
      (cutLaw ν a u b).real (cutSpread a u b G L₀ B D (2*τ₀) κ) := by
  have he := (cutPair_preserves hν.2.2.2 a u b).measure_preimage
    (cutSpread_measurable a u b hg hl B D (2*τ₀) κ).nullMeasurableSet
  rw [measureReal_def,measureReal_def,← he]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact priceSpread_transfer hX ha hb hG hL hτ

theorem price_perturbation (hν : PerturbationLaw ν) (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hw₀ : RegularTrack a b w₀) (h₀ : TracksIn a b H w₀) (hD : B+d₀*H ≤ D)
    (hG : LocalPrice a b G) (hL : LocalPrice a b L₀)
    (hg : Continuous G) (hl : Continuous L₀)
    (ht : ShiftTangent a u b q₁ q₂ w₀ G L₀ Λ)
    (hr : ∀ w, TracksIn a b B w → |L₀ w| ≤ R)
    (hd : 0 < d₀) (hκ : 0 < κ) (hR : 0 ≤ R) (hτ : 0 < τ₀)
    (hsmall : 16*τ₀ ≤ d₀*κ) :
    (ν : Measure RationalField).real (priceSpread a b G L₀ B D τ₀ κ) ≤
      64*(R+|Λ| * d₀)*τ₀/(d₀*κ^2) := by
  have ht' : 0 < 2*τ₀ := by positivity
  have he : 8*(2*τ₀) ≤ d₀*κ := by linarith
  refine (priceSpread_le_cut hν ha hb hG hL hg hl hτ B D κ).trans ?_
  have hf (θ : ℝ) (_ : θ ∈ Icc 0 d₀) :
      MeasurePreserving (velocityShift a u b p₁ q₁ p₂ q₂ θ) (fieldPairLaw ν)
        (cutLaw ν a u b) :=
    cutShift_preserves hν.2.1 hν.2.2.1 _ _ _ _ _ _ _
  refine (perturbation_bound (cutSpread_measurable a u b hg hl B D (2*τ₀) κ) hf
    (S := ShiftSlope a u b p₁ q₁ p₂ q₂ G L₀ B D (2*τ₀) Λ)
    hd hκ (show 0 ≤ R+|Λ| * d₀ by positivity) ht' he
    (fun _ _ _ h => shiftSlope_spread h Λ)
    (fun _ _ _ hθ hφ _ _ _ => shiftSlope_comparison ha hb h₁ h₂ hw₀ h₀ hD ht hθ hφ)
    (fun _ _ hθ _ h => shiftSlope_bound h hθ hr)).trans_eq ?_
  ring

end FPP3
