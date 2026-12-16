module

public import FPP3.Orbit.SavingOrbit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform growth of the total log saving
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {φ : ProbabilityMeasure RealField → ℝ} {D : ℝ}

theorem SpaceTimeLimits.saving_growth (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (ha : a < lowerIndex A) (hb : upperIndex A < b) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (j : ℕ) (Q : ProbabilityMeasure RealField), IsScalingLimit V Q →
      a*j-C ≤ savingChange Q j ∧ savingChange Q j ≤ b*j+C := by
  obtain ⟨hl,hu⟩ := h.saving_sharp hp hT hc hK hc₀ hc₁ hβ
  have hr := h.saving_ratios hp hK hc₀ hc₁ hβ
  obtain ⟨E,hE,he⟩ := hr.log_bound (d := -1) (b := -a)
    (by simpa only [neg_one_mul] using hl.1 (-a) (neg_lt_neg ha))
  obtain ⟨F,hF,hf⟩ := hr.log_bound (d := 1) (b := b)
    (by simpa only [one_mul] using hu.1 b hb)
  have ht := log_pos (by norm_num : (1:ℝ) < 2)
  refine ⟨(E+F)/log 2,by positivity,?_⟩
  intro j Q hQ
  have ht' : 1 ≤ (2:ℝ)^j := one_le_pow₀ (by norm_num)
  have h₁ := he _ ht' Q hQ
  have h₂ := hf _ ht' Q hQ
  rw [log_pow] at h₁ h₂
  rw [savingChange,le_div_iff₀ ht,div_le_iff₀ ht,sub_mul,add_mul,div_mul_cancel₀ _ ht.ne']
  exact ⟨by linarith only [h₁,hF],by linarith only [h₂,hE]⟩

theorem saving_slope (ν : ProbabilityMeasure RealField) (j : ℕ) :
    dyadicSlope savingRatio ν j = savingChange ν j / j := by
  rw [dyadicSlope,savingChange,log_pow,mul_comm (j:ℝ)]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem saving_enclose
    (hd : DyadicTests V (dyadicSlope savingRatio) lo hi)
    (hs : AdditiveOrbit (IsScalingLimit V) zoomTwo savingChange)
    (hf : CorrectedStep (IsScalingLimit V) zoomTwo savingChange φ D a b) :
    a ≤ lo ∧ hi ≤ b := by
  have hen (c d : ℝ) (hc : c < a) (hd' : b < d) : c ≤ lo ∧ hi ≤ d := by
    obtain ⟨k,hk,hl,hu⟩ := long_window hc hd' (2*D)
    have hk' : (0:ℝ) < k := by positivity
    apply hd.enclose
    intro Q hQ
    obtain ⟨hl',hu'⟩ := hs.bounds hf k hQ
    refine ⟨k,hk,?_⟩
    rw [saving_slope,le_div_iff₀ hk',div_le_iff₀ hk']
    exact ⟨hl.trans hl',hu'.trans hu⟩
  constructor
  · by_contra! hbad
    obtain ⟨q,hq,hq'⟩ := exists_between hbad
    exact hq.not_ge (hen q (b+1) hq' (by linarith)).1
  by_contra! hbad
  obtain ⟨q,hq,hq'⟩ := exists_between hbad
  exact hq'.not_ge (hen (a-1) q (by linarith) hq).2

end FPP3
