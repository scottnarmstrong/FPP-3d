module

public import FPP3.Braids.ShellFrequency
public import FPP3.Braids.ShellInflation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging the conditional chance of a bad renewal
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}
variable {Q : ℕ → ℕ → E → ℝ} {Z : ℝ}


def shellFailureTest (A : ℕ → ℕ → Set E) (Q : ℕ → ℕ → E → ℝ)
    (j k : ℕ) : Set E :=
  A j k ∪ {y | dyadicSize (shellDistance j k)/80 ≤ Q j k y}

theorem measurable_shellFailureTest (ha : ∀ j k, MeasurableSet (A j k))
    (hq : ∀ j k, Measurable (Q j k)) (j k : ℕ) :
    MeasurableSet (shellFailureTest A Q j k) :=
  (ha j k).union (measurableSet_le measurable_const (hq j k))

omit [IsProbabilityMeasure P] in
theorem renewal_charge {F : Ω → ℝ} (hf : ∀ ω, 0 ≤ F ω) (hh : IntegralBound P F C) (m : ℕ) :
    P.real {ω | dyadicSize m/80 ≤ F ω} ≤ C*(80*(2:ℝ)^m) := by
  have he := (mul_meas_ge_le_integral_of_nonneg (ae_of_all _ hf) hh.1
    (dyadicSize m/80)).trans hh.2
  have hu := dyadicSize_pos m
  refine (le_div_iff₀ (by positivity : 0 < dyadicSize m/80)).mpr ((mul_comm _ _).trans_le he)
    |>.trans_eq ?_
  rw [dyadicSize]
  field_simp

omit [MeasurableSpace E] [IsProbabilityMeasure P] in
theorem renewal_failure (hC : 0 ≤ C) (hq : ∀ y, 0 ≤ Q j k y)
    (hh : IntegralBound P (fun ω => Q j k (Y j ω)) C)
    (ha : P.real (Y j ⁻¹' A j k) ≤ C) :
    P.real (Y j ⁻¹' shellFailureTest A Q j k) ≤ 81*C*(2:ℝ)^shellDistance j k := by
  have hu := renewal_charge (fun ω => hq (Y j ω)) hh (shellDistance j k)
  rw [shellFailureTest,preimage_union]
  refine (measureReal_union_le _ _).trans ((add_le_add ha hu).trans ?_)
  have he := one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n:=shellDistance j k)
  linarith only [mul_le_mul_of_nonneg_left he hC]

end FPP3
