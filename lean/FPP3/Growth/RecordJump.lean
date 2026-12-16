module

public import FPP3.Slow.LongLaw
public import FPP3.Growth.OriginMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A fixed rational multiple of a high record has uniformly bounded cost

Uniform exponential moments give a strict gap below two at one small
Laplace parameter. If the radius grew too quickly at a fixed rational
multiple of a record, a subsequential limit would close that gap.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u A C ρ : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem common_origin_gap (hρ : 0 < ρ) (hr : ρ ≤ 1) (i : RationalStep) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      originRay ν i Z⁻¹ < 2 := by
  obtain ⟨L,hL,hb⟩ := scale_origin_bound hρ hr (stepSize_pos i) (stepSize_pos i) zero_lt_one
  have hl := zero_lt_one.trans_le hL
  let z := (L+1)⁻¹
  have hz : 0 < z := by unfold z; positivity
  have hz' : z ≤ 1 := inv_le_one_of_one_le₀ (by linarith)
  refine ⟨L+1,by linarith,?_⟩
  intro ν hν
  have hu := hb _ hν.scaled i ⟨le_rfl,le_rfl⟩
  have hi := hν.moments.integrable i hz
  have he : originRay ν i z ≤
      ∫ X, 1 + z * exp (1 * |rationalOrigin i X|) ∂(ν : Measure RationalField) := by
    refine integral_mono hi ((integrable_const 1).add (hu.1.const_mul z)) ?_
    intro X
    have hh := convexOn_exp.2 (mem_univ (0:ℝ)) (mem_univ |rationalOrigin i X|)
      (sub_nonneg.mpr hz') hz.le (sub_add_cancel _ _)
    simp only [smul_eq_mul,mul_zero,zero_add,exp_zero,mul_one] at hh
    simp only [one_mul]
    linarith only [hh,hz]
  rw [integral_add (integrable_const _) (hu.1.const_mul _),integral_const,
    probReal_univ,one_smul,integral_const_mul] at he
  have hsmall : z * L < 1 := by rw [show z = (L+1)⁻¹ by rfl,inv_mul_lt_iff₀ (by positivity)]; linarith
  exact he.trans_lt (by linarith only [hsmall,mul_le_mul_of_nonneg_left hu.2 hz.le])

theorem radius_jump_at_records {k : ℚ} {Z : ℝ} (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hk : 0 < k) (hZ : 1 ≤ Z)
    (hgap : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      originRay ν (rationalStep 0 k hk) Z⁻¹ < 2) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ u, PowerRecord (axisRadius μ f σ) ρ u →
      B ≤ powerRatio (axisRadius μ f σ) ρ u →
      axisRadius μ f σ ((k:ℝ)*u) ≤ Z * axisRadius μ f σ u := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  by_contra hb'
  push Not at hb'
  choose L hL hA hF using fun j => hb' _ (peakThreshold_gt C j).le
  have hh := slow_records_of_peaks hf hσ ha hb hρ hr hC hbase hL
    (fun j => (peakThreshold_gt C j).trans_le (hA j))
    (fun j => (le_max_right _ _).trans (hA j))
  obtain ⟨φ,ν,hφ,hν,hb''⟩ := slow_base_limit hμ hrad hf hσ ha hb hX hh hf₀ hm
  let i := rationalStep 0 k hk
  have hZ₀ := zero_lt_one.trans_le hZ
  obtain ⟨_,_,hbound⟩ := slow_rationalOrigin_moment hμ hrad hf hσ ha hb hX hh.envelope i
    (by positivity : 0 < 2 * Z⁻¹)
  apply (hgap ν hb'').not_ge
  refine slow_rational_lower_expectation hμ hf hσ ha hb hφ hν (origin_exp_continuous i Z⁻¹)
    (origin_exp_continuous i (2*Z⁻¹)) ?_ hbound ?_
  · intro X
    rw [mul_assoc,two_mul,exp_add,sq]
  filter_upwards with j
  have hQ := slowScale_pos hh.1 j (slow_length_pos hh.envelope j)
  have he : stepStart (rationalStep 0 k hk) = 0 := by simp [stepStart,rationalStep]
  have he' : stepEnd (rationalStep 0 k hk) = (k:ℝ) := rfl
  simp only [rationalOrigin_slow,he,he',slowRecord_origin_zero,abs_div,abs_of_pos hQ]
  have hl := zero_lt_one.trans_le (hL j).1
  have hv := one_le_mul_of_one_le_of_one_le hZ (axisRadius_one (μ := μ) hf hσ ha hb hl.le)
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  have hf' : 2 ≤ braidMoment μ (axialError f σ ((k:ℝ)*L j)) (Z * axisRadius μ f σ (L j)) :=
    le_of_not_gt fun hm' => (hF j).not_ge ((axisRadius_le_iff hf hσ ha hb
      (mul_pos hk' hl).le).mpr ⟨hv,hm'.le⟩)
  apply hf'.trans_eq
  unfold braidMoment
  refine integral_congr_ae (ae_of_all _ fun ω => ?_)
  dsimp only
  rw [axisParameters_scale ρ C (hL j).1,← div_eq_inv_mul,div_div,mul_comm _ Z]

end FPP3
