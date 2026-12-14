module

public import FPP3.Prism.ConditionalRecord
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Averaging over the plane index

The exceptional probability is allowed to be small only after averaging
over the planes. The information estimate uses the weaker exceptional
probability 1/B, since B already dominates the logarithm of the trip length.
-/

public section

open MeasureTheory Filter Set Real

namespace FPP3

variable {Ω ι κ : Type*} [Fintype ι] {m : MeasurableSpace Ω}
  [mΩ : MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {n B C d : ℝ}

theorem information_one_plane {D : Ω → ι} {E : Set Ω} {S : Finset ι}
    (y : ι → κ) (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hy : ∀ z, MeasurableSet {ω | y (D ω) = z}) (hE : MeasurableSet E)
    (hn : 0 < n) (hB : 1 ≤ B) (hC : 0 ≤ C)
    (hS : (S.card : ℝ) ≤ n * B ^ C) (hI : (Fintype.card ι : ℝ) ≤ n ^ d)
    (hs : ∀ᵐ ω ∂P, ω ∈ E → D ω ∈ S)
    (hpos : ∀ᵐ ω ∂P, ω ∈ E →
      eventMass P m (E ∩ {x | y (D x) = y (D ω)}) ω ≤ B ^ C / n) :
    recordInformation P (symbolMass P m D univ) ≤
      3 + 2 * C * log B + P.real Eᶜ * (d * log n) := by
  have hp := zero_lt_one.trans_le hB
  have h := crossing_information y hm hd hy hE (by positivity) (by positivity)
    (by positivity) hS hI hs hpos
  have hpow := rpow_pos_of_pos hp C
  have hx : B ^ C / n * (n * B ^ C) = B ^ C * B ^ C := by field_simp
  rw [hx, log_mul hpow.ne' hpow.ne', log_rpow hp, log_rpow hn] at h
  have hr : P.real E ≤ 1 := measureReal_le_one
  have hlog := mul_nonneg hC (log_nonneg hB)
  linarith [mul_le_of_le_one_left hlog hr]

/-- Quantitative version of the information bound in Prism, summed over
an arbitrary finite set of planes. -/
theorem crossing_information_sum {I : Type*} (J : Finset I)
    {D : I → Ω → ι} {E : I → Set Ω} {S : I → Finset ι} {past : I → MeasurableSpace Ω}
    (y : ι → κ) (hm : ∀ i ∈ J, past i ≤ mΩ)
    (hd : ∀ i ∈ J, ∀ a, MeasurableSet {ω | D i ω = a})
    (hy : ∀ i ∈ J, ∀ z, MeasurableSet {ω | y (D i ω) = z})
    (hE : ∀ i ∈ J, MeasurableSet (E i))
    (hn : 1 ≤ n) (hB : 1 ≤ B) (hlog : log n ≤ B) (hC : 0 ≤ C) (hdim : 0 ≤ d)
    (hS : ∀ i ∈ J, ((S i).card : ℝ) ≤ n * B ^ C)
    (hI : (Fintype.card ι : ℝ) ≤ n ^ d)
    (hs : ∀ i ∈ J, ∀ᵐ ω ∂P, ω ∈ E i → D i ω ∈ S i)
    (hpos : ∀ i ∈ J, ∀ᵐ ω ∂P, ω ∈ E i →
      eventMass P (past i) (E i ∩ {x | y (D i x) = y (D i ω)}) ω ≤ B ^ C / n)
    (he : (∑ i ∈ J, P.real (E i)ᶜ) ≤ J.card / B) :
    (∑ i ∈ J, recordInformation P (symbolMass P (past i) (D i) univ)) ≤
      J.card * (3 + 2 * C * log B + d) := by
  have h := Finset.sum_le_sum (s := J) fun i hi => information_one_plane y (hm i hi)
    (hd i hi) (hy i hi) (hE i hi) (zero_lt_one.trans_le hn) hB hC (hS i hi) hI
    (hs i hi) (hpos i hi)
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.sum_mul] at h
  have hB₀ := zero_lt_one.trans_le hB
  have hb : (∑ i ∈ J, P.real (E i)ᶜ) * (d * log n) ≤ J.card * d := by
    calc
      _ ≤ J.card / B * (d * log n) :=
        mul_le_mul_of_nonneg_right he (mul_nonneg hdim (log_nonneg hn))
      _ ≤ J.card / B * (d * B) := mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hlog hdim) (by positivity)
      _ = _ := by field_simp
  linarith

end FPP3
