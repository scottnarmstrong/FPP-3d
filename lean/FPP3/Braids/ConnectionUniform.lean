module

public import FPP3.Braids.ConnectionPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform connection tails in all record units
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

theorem ball_connection_tail (h : ScaledModel ν ρ) (hab : a < b)
    (ht : (b:ℝ)-a ≤ 1) (hρ : 0 < ρ) (hr : ρ ≤ 1)
    (hv : 0 ≤ v) (hW : 0 < W) (hB : W^2 ≤ B *
      (((b:ℝ)-a) * ((b:ℝ)-a)^ρ)) :
    (ν : Measure RationalField).real
      {X | ¬ BallConnection X a b W (connectionTotal ((b:ℝ)-a) ρ v B)} ≤
      5000 * exp (-v) := by
  have he : {X | ¬ BallConnection X a b W (connectionTotal ((b:ℝ)-a) ρ v B)}
      ≤ᵐ[(ν : Measure RationalField)] {X | ¬ ConnectionControl X ρ v W hab} :=
    h.1.mono fun _ hX => mt (connected_ball hX hab hρ hr hv hW hB)
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae he)).trans
    (connection_control_tail h hab ht hv W)

noncomputable def scaleRadius (s ρ : ℝ) : ℝ := s^((1+ρ)/2)

theorem scaleRadius_pos (hs : 0 < s) (ρ : ℝ) : 0 < scaleRadius s ρ :=
  Real.rpow_pos_of_pos hs _

theorem scaleRadius_sq (hs : 0 < s) (ρ : ℝ) : scaleRadius s ρ ^ 2 = s * s^ρ := by
  rw [scaleRadius,← Real.rpow_mul_natCast hs.le]
  push_cast
  rw [show (1+ρ)/2*2 = 1+ρ by ring,Real.rpow_add hs,Real.rpow_one]

theorem scaleRadius_le (hs : 0 < s) (hr : ρ ≤ 1) :
    scaleRadius s ρ ^ 2 ≤ 64 * (s / 8 * (s / 8)^ρ) := by
  have ht := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 8) hr
  rw [Real.rpow_one] at ht
  rw [scaleRadius_sq hs,Real.div_rpow hs.le (by norm_num)]
  have hh : 0 < (8:ℝ)^ρ := by positivity
  field_simp
  linarith only [ht]

noncomputable def connectionPrice (s ρ v : ℝ) : ℝ := connectionTotal (s/8) ρ v 64

theorem short_connection_tail (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1)
    (hv : 0 ≤ v) (hs : 0 < s) (hs' : s ≤ 1)
    (he : (b:ℝ)-a = s/8) :
    (ν : Measure RationalField).real
      {X | ¬ BallConnection X a b (scaleRadius s ρ) (connectionPrice s ρ v)} ≤
      5000 * exp (-v) := by
  have hab : a < b := by exact_mod_cast sub_pos.mp (he.symm ▸ (by positivity : 0 < s/8))
  have hh := ball_connection_tail h hab (by linarith) hρ hr hv (scaleRadius_pos hs ρ)
    (B := 64) (by rw [he]; exact scaleRadius_le hs hr)
  rwa [he] at hh

end FPP3
