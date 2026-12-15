module

public import FPP3.Braids.TentSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform perturbation estimate for a triangular change of velocity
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
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}


noncomputable def tentError (B H d₀ τ₀ κ : ℝ) : ℝ :=
  64*(2*B+H*d₀)*τ₀/(d₀*κ^2)

theorem tent_perturbation (hν : PerturbationLaw ν) (hab : a < b)
    (hu : u ∈ Icc a b) (he : ‖e₀‖ = 1) (hG : Continuous G₀)
    (hB : 0 ≤ B) (hH : (b:ℝ)-a ≤ H) (hD : B+d₀*H ≤ D)
    (hd : 0 < d₀) (hκ : 0 < κ) (hτ : 0 < τ₀)
    (hsmall : 16*τ₀ ≤ d₀*κ) :
    (ν : Measure RationalField).real
      (priceSpread a b (endpointPrice a b G₀) (tentSlope a u b e₀) B D τ₀ κ) ≤
      tentError B H d₀ τ₀ κ := by
  have h₁ := tentTrack_left hu.2 a e₀
  have h₂ := tentTrack_right hu.1 b e₀
  have ht := shiftTangent_invariant hu.1 hu.2 h₁ h₂ (endpointPrice_tent hu.1 hu.2 G₀ e₀)
  have hc := bentTrack_regular hu.1 hu.2 h₁ h₂ (tentTrack_bound hab hu.1 hu.2 he)
  have hp : TracksIn a b H (tentTrack a u b e₀) :=
    fun l _ => (tentTrack_bound hab hu.1 hu.2 he l).trans hH
  have hr (w : RationalTrajectory) (hw : TracksIn a b B w) :
      |actionCutSlope a u b (tentLeft a u b e₀) (tentRight a u b e₀) w| ≤ 2*B := by
    simpa only [tentSpeeds hab hu.1 hu.2 he,mul_one] using
      actionCutSlope_bound hu.1 hu.2 (tentLeft a u b e₀) (tentRight a u b e₀) hw
  rw [tentSlope_identity hab]
  refine (price_perturbation hν hu.1 hu.2 h₁ h₂ hc hp hD
    (endpointPrice_local hab.le _) (actionCutSlope_local hu.1 hu.2 _ _)
    (endpointPrice_continuous a b hG) (actionCutSlope_continuous _ _ _ _ _) ht hr hd hκ
    (by positivity) hτ hsmall).trans ?_
  have h := (tentEnergy_bound hab hu.1 hu.2 he).trans hH
  unfold tentError
  gcongr

theorem tentError_small (hB : 0 ≤ B) (hH : 0 ≤ H) (hd : 0 < d₀)
    (hκ : 0 < κ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ 16*τ₀ ≤ d₀*κ ∧ tentError B H d₀ τ₀ κ ≤ ε := by
  let R := 64*(2*B+H*d₀)
  have hR : 0 ≤ R := by unfold R; positivity
  let τ₀ := min (d₀*κ/16) (ε*(d₀*κ^2)/(R+1))
  have hτ : 0 < τ₀ := by unfold τ₀; positivity
  refine ⟨τ₀,hτ,?_,?_⟩
  · exact (le_div_iff₀' (by norm_num : (0:ℝ) < 16)).mp (min_le_left _ _)
  rw [tentError,div_le_iff₀ (by positivity)]
  have he : τ₀ ≤ ε*(d₀*κ^2)/(R+1) := min_le_right _ _
  rw [le_div_iff₀' (by positivity)] at he
  exact (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hτ.le).trans he

end FPP3
