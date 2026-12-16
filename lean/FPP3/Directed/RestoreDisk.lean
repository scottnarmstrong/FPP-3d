module

public import FPP3.Directed.PhysicalDetour
public import FPP3.Scaling.CommonLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Restoring the original passage times in the disk estimate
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

variable {u A : ℝ} {ω : WhiteNoiseConfig (Pt 2)} {ρ : ℝ} {m : ℝ → ℝ}

theorem diskGap_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hs : 0 < s) (ht : 0 < t)
    (hn : 0 < n) (hA : 0 < axisFluctuation μ id f σ n) (r : ℝ) :
    MeasurableSet {ω | DiskGap f σ n s t (axisFluctuation μ id f σ n) r ω} := by
  have he : {ω | DiskGap f σ n s t (axisFluctuation μ id f σ n) r ω} =
      realFluctuationField μ hf hσ hb n ⁻¹' Detour hs ht r :=
    Set.ext fun ω => (detour_iff_diskGap hf hσ hb hs ht hn hA ω r).symm
  rw [he]
  exact realFluctuationField_measurable hf hσ ha hb n (detour_open hs ht r).measurableSet

theorem DiskGap.restore (hu : 0 < u) (hA : 0 < A)
    (h : DiskGap f (fun z => σ z / u) n s t (u⁻¹*A) r ω) :
    DiskGap f σ n s t A (min r (r*√(u⁻¹))) ω := by
  intro z hz
  have hz' : ‖z‖ ≤ r * √(n*(u⁻¹*A)) := by
    rw [show n*(u⁻¹*A) = u⁻¹*(n*A) by ring,Real.sqrt_mul (inv_pos.mpr hu).le,← mul_assoc]
    exact hz.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) (sqrt_nonneg _))
  have hh := h z hz'
  dsimp only at hh ⊢
  simp only [passageTime_div_response f σ hu,inv_mul_eq_div,← mul_div_assoc,← add_div,
    div_lt_div_iff_of_pos_right hu] at hh
  exact lt_of_le_of_lt (add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (min_le_left _ _) hA.le)) hh

theorem normalized_disk_gap (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hp : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (h : SpaceTimeLimits (realFluctuationLaw hμ hf hσ ha hb)
      (axisFluctuation μ id f σ) m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      ENNReal.ofReal r ≤ μ {ω | DiskGap f σ n s t (axisFluctuation μ id f σ n) r ω} := by
  obtain ⟨r,hr,he⟩ := h.detour hK hc₀ hc₁ hβ hs ht
  refine ⟨r,hr,?_⟩
  filter_upwards [he,eventually_ge_atTop T,eventually_gt_atTop 0] with n hh hn hn'
  change ENNReal.ofReal r ≤
    (μ.map (realFluctuationField μ hf hσ hb n)) (Detour hs ht r) at hh
  rw [Measure.map_apply (realFluctuationField_measurable hf hσ ha hb n)
    (detour_open hs ht r).measurableSet] at hh
  exact hh.trans (measure_mono fun ω hω => (detour_iff_diskGap hf hσ hb hs ht hn'
    (hp.positive hn) ω r).mp hω)

end FPP3
