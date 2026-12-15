module

public import FPP3.Braids.EnvelopeRatio
public import FPP3.Braids.MotionScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the price and spatial units of two nested intervals
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}


noncomputable def localGauge (ν : ProbabilityMeasure RationalField) (u : ℝ) :=
  gaugeEnvelope ν ((1:ℝ)/5) u

noncomputable def localWidth (ν : ProbabilityMeasure RationalField) (u : ℝ) :=
  √(u * localGauge ν u)

theorem localGauge_pos (hν : MomentLimit ν) (hu : 0 < u) (hu' : u ≤ 1) :
    0 < localGauge ν u :=
  gaugeEnvelope_pos hν (by norm_num) hu hu'

theorem localWidth_pos (hν : MomentLimit ν) (hu : 0 < u) (hu' : u ≤ 1) :
    0 < localWidth ν u :=
  Real.sqrt_pos.mpr (mul_pos hu (localGauge_pos hν hu hu'))

theorem localWidth_sq (hν : MomentLimit ν) (hu : 0 < u) (hu' : u ≤ 1) :
    localWidth ν u ^ 2 = u * localGauge ν u :=
  Real.sq_sqrt (mul_pos hu (localGauge_pos hν hu hu')).le

theorem localGauge_small (hν : MomentLimit ν) (hd : 0 < d) (hdu : d ≤ u) (hu : u ≤ 1) :
    localGauge ν d / localGauge ν u ≤ (d/u)^((1:ℝ)/5) := by
  have hp := hd.trans_le hdu
  have hh := gaugeEnvelope_ratio hν (by norm_num : (1:ℝ)/5 ≤ 1/3) hd hdu hu
  rw [← inv_div,Real.inv_rpow (by positivity),inv_mul_le_iff₀ (by positivity)] at hh
  rw [div_le_iff₀ (localGauge_pos hν hp hu)]
  exact hh

theorem localGauge_large (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hu : 0 < u) (hud : u ≤ d) (hd : d ≤ 1) :
    localGauge ν d / localGauge ν u ≤ K * (d/u)^((11:ℝ)/20) := by
  rw [div_le_iff₀ (localGauge_pos hν hu (hud.trans hd)),mul_assoc]
  exact (hg _ _ hu hud hd).2

theorem localWidth_mono (hν : MomentLimit ν) (hu : 0 < u) (hud : u ≤ d) (hd : d ≤ 1) :
    localWidth ν u ≤ localWidth ν d := by
  have hh := localGauge_small hν hu hud hd
  have hp := localGauge_pos hν hu (hud.trans hd)
  have he := localGauge_pos hν (hu.trans_le hud) hd
  have ht := Real.rpow_le_one (div_nonneg hu.le (hu.trans_le hud).le)
    ((div_le_one (hu.trans_le hud)).mpr hud) (by norm_num : (0:ℝ) ≤ 1/5)
  exact Real.sqrt_le_sqrt (mul_le_mul hud ((div_le_one he).mp (hh.trans ht)) hp.le
    (hu.trans_le hud).le)

end FPP3
