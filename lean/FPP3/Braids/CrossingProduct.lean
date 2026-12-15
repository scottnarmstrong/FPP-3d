module

public import FPP3.Braids.CrossingProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Concatenating independent confined paths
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

theorem crossing_product (hν : ScaledModel ν ρ)
    (ha : a < u) (hb : u < b) (hD : C+D ≤ K) (B : ℝ) :
    (ν : Measure RationalField).real (ballCrossing a u B C) *
    (ν : Measure RationalField).real (ballCrossing u b B D) ≤
      (ν : Measure RationalField).real (ballCrossing a b B K) := by
  have hd : Disjoint (Ioo (a:ℝ) (u:ℝ)) (Ioo (u:ℝ) (b:ℝ)) :=
    disjoint_left.mpr fun _ hl hr => hl.2.not_ge hr.1.le
  have hi := two_restrictions hν.2.2.2.1 hd
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp hi _ _
    (ballCrossing_measurable ha B C) (ballCrossing_measurable hb B D)
  rw [ballCrossing_restrict,ballCrossing_restrict] at hh
  rw [measureReal_def,measureReal_def,← ENNReal.toReal_mul,← hh]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact fun h => confinedCrossing_join hX.2.1 hX.1 ha.le hb.le h.1 h.2 hD

theorem repeated_crossing (hν : ScaledModel ν ρ) (ha : 0 < a) (hv : 0 ≤ v)
    (h : v ≤ (ν : Measure RationalField).real (ballCrossing 0 a B D))
    (hn : 1 ≤ n) :
    v^n ≤ (ν : Measure RationalField).real (ballCrossing 0 ((n:ℚ)*a) B ((n:ℝ)*D)) := by
  induction n, hn using Nat.le_induction with
  | base => simpa only [pow_one,Nat.cast_one,one_mul] using h
  | succ n hn ih =>
    have h₀ : 0 < (n:ℚ) * a := mul_pos (by exact_mod_cast hn) ha
    have h₁ := lt_add_of_pos_left ((n:ℚ)*a) ha
    have h₂ := h.trans (translate_crossing_prob hν ha ((n:ℚ)*a) B D)
    rw [pow_succ,Nat.cast_succ,Nat.cast_succ,
      show ((n:ℚ)+1)*a = a+n*a by ring]
    exact (mul_le_mul ih h₂ hv measureReal_nonneg).trans
      (crossing_product hν h₀ h₁ (by linarith) B)

theorem repeated_crossing_remainder (hν : ScaledModel ν ρ) (ha : 0 < a) (hv : 0 ≤ v)
    (h : v ≤ (ν : Measure RationalField).real (ballCrossing 0 a B D))
    (hn : 1 ≤ n) (ht : (n:ℚ)*a ≤ 1) (hC : 0 ≤ C) (hD : (n:ℝ)*D + C ≤ K)
    (hr : (n:ℚ)*a < 1 → 1/2 ≤
      (ν : Measure RationalField).real (ballCrossing ((n:ℚ)*a) 1 B C)) :
    v^n/2 ≤ (ν : Measure RationalField).real (ballCrossing 0 1 B K) := by
  have he := repeated_crossing hν ha hv h hn
  rcases ht.eq_or_lt with ht | ht
  · rw [ht] at he
    exact (half_le_self (pow_nonneg hv n)).trans (he.trans
      (ballCrossing_prob_mono hν zero_le_one le_rfl (by linarith)))
  have h₀ : 0 < (n:ℚ) * a := mul_pos (by exact_mod_cast hn) ha
  rw [div_eq_mul_one_div]
  exact (mul_le_mul he (hr ht) (by norm_num) measureReal_nonneg).trans
    (crossing_product hν h₀ ht hD B)

end FPP3
