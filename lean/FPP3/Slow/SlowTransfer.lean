module

public import FPP3.Slow.SlowNormalization
public import FPP3.Slow.SlowCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transfer of short and long axial moment bounds
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {M : SlowParameters} {L : ℕ → ℝ} {a b d s : ℝ} {φ : ℕ → ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}

theorem slow_axis_transfer (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (ht : RationalStationary ν) (hm : OriginMoments ν) (i : RationalStep) (hs : 0 < s)
    (hp : ∀ᶠ j in atTop, braidMoment μ (axialError f σ (stepSize i * L j))
      (s * slowScale M j (L j)) ≤ 2) :
    IsOs (ν : Measure RationalField) 1 s (fun X => |rationalOrigin i X|) := by
  let k := rationalStep 0 (i.val.2-i.val.1) (sub_pos.mpr i.property)
  have he : translateStep i.val.1 k = i := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (sub_add_cancel _ _)
  rw [slow_origin_os hm i hs,← he,originRay_translate ht]
  obtain ⟨_,_,hh⟩ := slow_rationalOrigin_moment hμ hrad hf hσ ha hb hX h k (inv_pos.mpr hs)
  refine (slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν (origin_exp_continuous k s⁻¹)
    (fun _ => (exp_pos _).le) (K := 2) ?_).2
  filter_upwards [hh,hp] with j hj hp'
  refine ⟨hj.1,?_⟩
  have hi : stepStart k = 0 := by simp [k,stepStart,rationalStep]
  have hk : stepEnd k = stepSize i := by
    simp [k,stepSize,stepEnd,stepStart,rationalStep]
  have hQ := slowScale_pos h.1 j (slow_length_pos h j)
  simp only [rationalOrigin_slow,hi,hk,slowRecord_origin_zero,abs_div,abs_of_pos hQ]
  refine le_trans (le_of_eq ?_) hp'
  unfold braidMoment
  refine integral_congr_ae (ae_of_all _ fun ω => ?_)
  dsimp only
  rw [← div_eq_inv_mul,div_div,mul_comm (slowScale M j (L j))]

theorem slow_past (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (ht : RationalStationary ν) (hm : OriginMoments ν) (i : RationalStep)
    (hi : stepSize i ≤ 1) :
    IsOs (ν : Measure RationalField) 1 ((stepSize i)^(slowIndex M))
      (fun X => |rationalOrigin i X|) := by
  have hs := stepSize_pos i
  refine slow_axis_transfer hμ hrad hf hσ ha hb hX h hφ hν ht hm i
    (Real.rpow_pos_of_pos hs _) ?_
  filter_upwards [(Tendsto.const_mul_atTop hs (tendsto_slow_length h)).eventually
    (eventually_ge_atTop 1)] with j hj
  exact slow_moment_scaled h j hs hi hj

end FPP3
