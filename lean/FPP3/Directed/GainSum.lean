module

public import FPP3.Directed.MiddleLaw
public import FPP3.Indices.DyadicBias
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Averages of midpoint gains and the logarithmic slope of the bias
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

/-- All the gains are measured in a single law, at successive durations.
The logarithms are taken after averaging over the two independent slabs. -/
noncomputable def gainAverage (ν : ProbabilityMeasure RealField) (n : ℕ) : ℝ :=
  (∑ j ∈ Finset.range n, log (2-relativeGain ν (show 0 < (2:ℝ)^j by positivity))) /
    (n * log 2)

theorem DirectedLaw.gain_sum (h : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hc₁ : 0 < c₁) (n : ℕ) :
    (∑ j ∈ Finset.range n, log (2-relativeGain ν (show 0 < (2:ℝ)^j by positivity))) =
      log (biasRatio ν (2^n)) := by
  have he (k : ℕ) : log (2-relativeGain ν (show 0 < (2:ℝ)^k by positivity)) =
      log (limitBias ν (2^(k+1))) - log (limitBias ν (2^k)) := by
    have hh := (h.relative_gain hp hc₁ (show 0 < (2:ℝ)^k by positivity)).2
    rw [← mul_two,← pow_succ] at hh
    rw [hh,log_div (hp.bias_pos hc₁ (by positivity)).ne' (hp.bias_pos hc₁ (by positivity)).ne']
  have hi := Finset.sum_range_sub (fun k : ℕ => log (limitBias ν (2^k))) n
  simp only [he]
  rw [hi,pow_zero,biasRatio,log_div (hp.bias_pos hc₁ (by positivity)).ne'
    (hp.bias_pos hc₁ zero_lt_one).ne']

theorem DirectedLaw.gain_average (h : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hc₁ : 0 < c₁) (n : ℕ) :
    gainAverage ν n = dyadicSlope biasRatio ν n := by
  rw [gainAverage,h.gain_sum hp hc₁,dyadicSlope,log_pow]

theorem DirectedLaw.gain_limit {κ : ℝ} (h : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hc₁ : 0 < c₁) (he : FieldExponent ν κ) :
    Tendsto (gainAverage ν) atTop (𝓝 κ) := by
  have ht := tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)
  have hc : Tendsto (fun _ : ℕ => log (limitBias ν 1)) atTop
      (𝓝 (log (limitBias ν 1))) := tendsto_const_nhds
  have hz := hc.div_atTop (tendsto_log_atTop.comp ht)
  have hh := (he.2.1.1.comp ht).sub hz
  rw [sub_zero] at hh
  exact hh.congr fun n => by
    rw [h.gain_average hp hc₁,dyadicSlope,biasRatio,
      log_div (hp.bias_pos hc₁ (by positivity)).ne' (hp.bias_pos hc₁ zero_lt_one).ne',sub_div]
    rfl

end FPP3
