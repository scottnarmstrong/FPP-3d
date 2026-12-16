module

public import FPP3.Growth.RecordGain
public import FPP3.Growth.IncreasePower
public import FPP3.Growth.LastRecord
public import FPP3.Growth.RecordTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# A common lower bound in terms of every earlier radius

Maximize the ratio of radius to power before a putative counterexample.
The next doubling lies past that counterexample, leaving only a bounded
multiple of the record distance to fill. Positive association combines
a fast crossing up to the record with a bounded cost on the remainder.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u n A C D ρ α : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem common_power_maximum (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (ht : Tendsto (powerRatio (axisRadius μ f σ) ρ) atTop atTop)
    {T : ℝ} (hT : 1 ≤ T)
    (hno : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ → ¬ FutureMoment ν T)
    (hα₀ : 50/1099 < α) (hαT : T^(α-50/1099) ≤ 4/3) (hD₀ : D = T^2)
    {p c : ℝ} (hp : 0 < p) (hc : 0 < c)
    (hc' : 2*(c*D^α)^2 ≤ p)
    (htail : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      p < unitTail ν (fillingAllowance 0 D α+1+1)) :
    ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n → ∀ t ∈ Icc 1 n,
      c * powerRatio (axisRadius μ f σ) α t * n^α ≤
        axisFluctuation μ id f σ n := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Q := axisRadius μ f σ
  have hD : 1 ≤ D := hD₀.symm ▸ one_le_pow₀ hT
  have hρα₀ : ρ ≤ 50/1099 := by linarith only [hr]
  have hρα := hρα₀.trans hα₀.le
  have hα := hρ.le.trans hρα
  have hQ (t : ℝ) (h : 1 ≤ t) : 1 ≤ Q t := axisRadius_one hf hσ ha hb (zero_le_one.trans h)
  obtain ⟨B,hB,hgain⟩ := power_gain_in_window hμ hrad hf hσ ha hb hX hf₀ hm hρ hr hC hbase hno
  have hgain' := gain_twice (axisRadius_continuous hf hσ ha hb) hQ hρα₀ hα₀ hαT hT hgain
  rw [← hD₀] at hgain'
  by_contra hbad
  have hh := last_record_of_failure (axisRadius_continuous hf hσ ha hb) hQ hρα ht
    hB hgain' hc hbad
  choose L N hL hA hl hn hv hmax using fun j => hh (max (peakThreshold C j) (b+1))
  have hA' (j) := (le_max_left _ _).trans (hA j)
  have he (j) := (hA' j).trans (powerRatio_lower (hQ _ (hL j).1) (hL j).1 hρα)
  have hg := slow_records_of_peaks hf hσ ha hb hρ hr hC hbase
    (fun j => (hL j).weaken (hQ _ (hL j).1) hρα)
    (fun j => (peakThreshold_gt C j).trans_le (he j))
    (fun j => (le_max_right _ _).trans (he j))
  obtain ⟨j,hj⟩ := (common_tail_frequently hμ hrad hf hσ ha hb hX hf₀ hm hg hp htail).exists
  rw [axisParameters_scale ρ C (hL j).1] at hj
  let A := powerRatio Q α (L j)
  have hpos : 0 < A := powerRatio_pos (hQ _ (hL j).1) (hL j).1 α
  have hQ₀ : 0 < Q (L j) := zero_lt_one.trans_le (hQ _ (hL j).1)
  have hAQ : A*(L j)^α = Q (L j) := powerRatio_mul _ _ (zero_lt_one.trans_le (hL j).1)
  have hfill : b+1 ≤ fillingAllowance 0 D α * Q (L j) := by
    have h₁ : 1 ≤ fillingAllowance 0 D α := by
      unfold fillingAllowance
      exact le_trans (by norm_num : (1:ℝ) ≤ 0+1) (le_max_left _ _)
    have h₂ : b+1 ≤ A := (le_max_right _ _).trans (hA j)
    exact h₂.trans ((le_mul_of_one_le_right hpos.le (Real.one_le_rpow (hL j).1 hα)).trans
      (hAQ.le.trans (le_mul_of_one_le_left hQ₀.le h₁)))
  have ht' := peak_variance hμ hrad hf hσ ha hb hX hf₀ hm hfill hα hD (hL j).1 (hl j)
    (hn j) (hmax j)
  have hu := small_peak_probability measureReal_nonneg hα (mul_pos hc hpos) hD hpos
    (hL j).1 (hl j) (hn j) hAQ.le (axisFluctuation_nonneg _) (hv j) ht'
  refine hj.not_ge (hu.trans (le_trans ?_ hc'))
  change 2*(c*A*D^α)^2/A^2 ≤ 2*(c*D^α)^2
  exact le_of_eq (by field_simp)

end FPP3
