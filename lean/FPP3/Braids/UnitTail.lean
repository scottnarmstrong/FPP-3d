module

public import FPP3.Braids.ConfinedTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The lower tail of the unit cost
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
variable {η : ℝ} {i₀ : RationalStep}

noncomputable def unitTail (ν : ProbabilityMeasure RationalField) (H : ℝ) : ℝ :=
  (ν : Measure RationalField).real {X | rationalOrigin unitStep X ≤ -H}

noncomputable def unitRate (ν : ProbabilityMeasure RationalField) (H : ℝ) : ℝ :=
  -log (unitTail ν H)

theorem unitTail_antitone (ν : ProbabilityMeasure RationalField) : Antitone (unitTail ν) :=
  fun _ _ h => measureReal_mono (fun _ hx => le_trans hx (neg_le_neg h))

theorem unitTail_upper (hν : ScaledModel ν ρ) (hH : 0 ≤ H) :
    unitTail ν H ≤ 2*exp (-H) := by
  refine (measureReal_mono ?_).trans (hν.point_tail unitStep_size.le 0 0 hH)
  intro X hx
  change rationalOrigin unitStep X ≤ -H at hx
  change (stepSize unitStep)^ρ * H ≤ |X unitStep (0,0) - kinetic (stepSize unitStep) 0 0|
  simp only [unitStep_size,one_rpow,one_mul,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),
    zero_div,sub_zero]
  exact (le_neg.mpr hx).trans (neg_le_abs _)

theorem unitTail_confined (hν : ScaledModel ν ρ) (B H : ℝ) :
    (ν : Measure RationalField).real (ballCrossing 0 1 B (-H)) ≤ unitTail ν H := by
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  intro hx
  obtain ⟨w,hw,hw',_,ha⟩ := (confinedCrossing_iff hX.2.1 zero_le_one).mp hx
  have he := actionLe_link ha (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
    zero_lt_one
  rw [hw,hw'] at he
  exact he

theorem unitTail_positive (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) (H : ℝ) : 0 < unitTail (scaleLaw ν ρ i) H := by
  obtain ⟨K,α,_,_,hh⟩ := confined_tail hρ hr
  obtain ⟨t,ht,he⟩ := ((eventually_ge_atTop H).and hh).exists
  exact (exp_pos _).trans_le ((he _ hν i hi).trans
    ((unitTail_confined (scale_model_step hν hr hi.1) _ _).trans (unitTail_antitone _ ht)))

theorem unitRate_mono (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) : Monotone (unitRate (scaleLaw ν ρ i)) :=
  fun _ _ h => neg_le_neg (Real.log_le_log (unitTail_positive hν hρ hr hi _)
    (unitTail_antitone _ h))

theorem unitTail_eq (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) (H : ℝ) :
    unitTail (scaleLaw ν ρ i) H = exp (-unitRate (scaleLaw ν ρ i) H) := by
  rw [unitRate,neg_neg,Real.exp_log (unitTail_positive hν hρ hr hi H)]

end FPP3
