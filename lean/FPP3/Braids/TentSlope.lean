module

public import FPP3.Braids.TentTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized slope is the displacement from the endpoint chord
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


noncomputable def trackResidual (a u b : ℚ) (w : RationalTrajectory) : BraidSpace :=
  w u - affineSegment a b (w a) (w b) u

noncomputable def tentSlope (a u b : ℚ) (e₀ : BraidSpace) (w : RationalTrajectory) : ℝ :=
  ⟪trackResidual a u b w,e₀⟫

theorem tentSlope_identity (hab : a < b) (u : ℚ) (e₀ : BraidSpace) :
    tentSlope a u b e₀ = actionCutSlope a u b (tentLeft a u b e₀) (tentRight a u b e₀) := by
  funext w
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  rw [tentSlope,trackResidual,affineSegment_formula,affineSpeed,actionCutSlope,tentLeft,tentRight]
  simp only [inner_sub_left,inner_add_left,real_inner_smul_left,real_inner_smul_right]
  field_simp
  ring

theorem tentEnergy_bound (hab : a < b) (ha : a ≤ u) (hb : u ≤ b) (he : ‖e₀‖ = 1) :
    |2*cutEnergy a u b (tentLeft a u b e₀) (tentRight a u b e₀)| ≤ (b:ℝ)-a := by
  have ht := tentSpeeds hab ha hb he
  have hl : 0 ≤ (u:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast ha)
  have hr : 0 ≤ (b:ℝ)-u := sub_nonneg.mpr (by exact_mod_cast hb)
  have hp : ‖tentLeft a u b e₀‖^2 ≤ 1 :=
    pow_le_one₀ (norm_nonneg _) (by linarith only [ht,norm_nonneg (tentRight a u b e₀)])
  have hq : ‖tentRight a u b e₀‖^2 ≤ 1 :=
    pow_le_one₀ (norm_nonneg _) (by linarith only [ht,norm_nonneg (tentLeft a u b e₀)])
  rw [cutEnergy,abs_of_nonneg (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left hp hl,mul_le_mul_of_nonneg_left hq hr]

noncomputable def endpointPrice (a b : ℚ) (G₀ : BraidPair → ℝ)
    (w : RationalTrajectory) : ℝ := G₀ (w a,w b)

theorem endpointPrice_local (hab : a ≤ b) (G₀ : BraidPair → ℝ) :
    LocalPrice a b (endpointPrice a b G₀) := by
  intro w w' h
  rw [endpointPrice,endpointPrice,h (left_mem_Icc.mpr hab),h (right_mem_Icc.mpr hab)]

theorem endpointPrice_continuous (a b : ℚ) (hG : Continuous G₀) :
    Continuous (endpointPrice a b G₀) :=
  hG.comp ((continuous_apply a).prodMk (continuous_apply b))

theorem endpointPrice_tent (ha : a ≤ u) (hb : u ≤ b) (G₀ : BraidPair → ℝ)
    (e₀ : BraidSpace) (w : RationalTrajectory) (θ : ℝ) :
    endpointPrice a b G₀ (w+θ • tentTrack a u b e₀) = endpointPrice a b G₀ w := by
  obtain ⟨hl,hr⟩ := tentTrack_ends ha hb e₀
  simp only [endpointPrice,Pi.add_apply,Pi.smul_apply,hl,hr,smul_zero,add_zero]

end FPP3
