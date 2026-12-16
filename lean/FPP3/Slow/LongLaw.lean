module

public import FPP3.Slow.SlowLimit
public import FPP3.Slow.AxisPeaks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Long future windows imply a slow rational field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def peakThreshold (C : ℝ) (j : ℕ) : ℝ :=
  max ((j:ℝ)+2) (2*C*((j:ℝ)+1))

theorem peakThreshold_gt (C : ℝ) (j : ℕ) : 1 < peakThreshold C j :=
  lt_of_lt_of_le (by linarith only [Nat.cast_nonneg (α := ℝ) j] : 1 < (j:ℝ)+2)
    (le_max_left _ _)

theorem peakThreshold_grows (C : ℝ) : Tendsto (peakThreshold C) atTop atTop :=
  tendsto_atTop_mono (f := fun j : ℕ => (j:ℝ))
    (fun j => le_trans (le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 2))
      (le_max_left _ _)) tendsto_natCast_atTop_atTop

theorem slow_law_of_long (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (h : LongRecords (axisRadius μ f σ) ρ ((50:ℝ)/1099)) :
    ∃ ν : ProbabilityMeasure RationalField, SlowLaw ν ρ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  choose L hL hA hF using fun j => h _ (peakThreshold_gt C j).le
  have hh := slow_records_of_peaks hf hσ ha hb hρ hr hC hbase hL
    (fun j => (peakThreshold_gt C j).trans_le (hA j))
    (fun j => (le_max_right _ _).trans (hA j))
  have he (t : ℝ) (ht : 1 ≤ t) : ∀ᶠ j in atTop,
      powerRatio (axisRadius μ f σ) ((50:ℝ)/1099) (t*L j) ≤
        2 * powerRatio (axisRadius μ f σ) ((50:ℝ)/1099) (L j) := by
    filter_upwards [(peakThreshold_grows C).eventually (eventually_ge_atTop t)] with j hj
    have hl := zero_le_one.trans (hL j).1
    exact hF j _ ⟨le_mul_of_one_le_left hl ht,mul_le_mul_of_nonneg_right hj hl⟩
  obtain ⟨_,ν,_,_,hν⟩ := slow_law_limit hμ hrad hf hσ ha hb hX hh hf₀ hm
    (fun _ ht => future_of_powerRatio hf hσ ha hb ρ C ht (fun j => (hL j).1) (he _ ht))
  exact ⟨ν,hν⟩

end FPP3
