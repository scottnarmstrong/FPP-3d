module

public import FPP3.Braids.TranslateRoute
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confined crossings in the two systems of units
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem stretched_ball (hW : 0 < W) (hx : x ∈ closedBall 0 B) :
    W • x ∈ closedBall 0 (W*B) := by
  rw [mem_closedBall,dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_pos hW]
  rw [mem_closedBall,dist_zero_right] at hx
  exact mul_le_mul_of_nonneg_left hx hW.le

theorem stretched_confined (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hX : GlobalEnvelope X) (hab : a ≤ b)
    (h : stretchField hu W Q X ∈ confinedCrossing (closedBall 0 B) a b x y D) :
    X ∈ confinedCrossing (closedBall 0 (W*B)) (u*a) (u*b) (W • x) (W • y) (Q*D) := by
  obtain ⟨w,hw,hw',hs,ha⟩ := confinedCrossing_witness h
  refine (confinedCrossing_iff hX (mul_le_mul_of_nonneg_left hab hu.le)).mpr
    ⟨_,?_,?_,?_,stretch_action hu hQ hab ha⟩
  · rw [stretchTrack_eval hu,hw]
  · rw [stretchTrack_eval hu,hw']
  exact fun _ ht => stretched_ball hW (hs _ (stretch_interval hu ht))

theorem shrink_crossing (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hU : W^2 = (u:ℝ)*Q) (hX : GlobalEnvelope X) (h : X ∈ ballCrossing 0 1 B D) :
    stretchField hu W Q X ∈ ballCrossing 0 u⁻¹ (B/W) (D/Q) := by
  have he : stretchField (inv_pos.mpr hu) W⁻¹ Q⁻¹ (stretchField hu W Q X) ∈
      confinedCrossing (closedBall 0 B) 0 1 0 0 D := by
    rwa [stretchField_inverse hu hW hQ]
  have hh := stretched_confined (inv_pos.mpr hu) (inv_pos.mpr hW) (inv_pos.mpr hQ)
    (stretch_global hu hW hQ hU hX) zero_le_one he
  rw [mul_zero,mul_one,smul_zero,inv_mul_eq_div,inv_mul_eq_div] at hh
  exact hh

theorem shrink_crossing_failure (hν : ScaledModel ν ρ)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q) (B D : ℝ) :
    (stretchLaw ν hu W Q : Measure RationalField).real (ballCrossing 0 u⁻¹ (B/W) (D/Q))ᶜ ≤
      (ν : Measure RationalField).real (ballCrossing 0 1 B D)ᶜ := by
  rw [measureReal_def,stretchLaw_apply ν hu hW hQ]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact fun hn h => hn (shrink_crossing hu hW hQ hU hX.2.1 h)

end FPP3
