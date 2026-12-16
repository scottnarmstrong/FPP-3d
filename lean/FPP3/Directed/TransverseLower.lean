module

public import FPP3.Directed.RestoreDisk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A lower bound for transverse fluctuations throughout the full range of distances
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

theorem canonical_disk_gap (hμ : IsWhiteNoise id μ)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation μ id f σ n
      0 < A ∧ ENNReal.ofReal r ≤ μ {ω | DiskGap f σ n s t A r ω} := by
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,_,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,_,_,hp,h⟩ := hw hμ hf₀ hrad hf hI hσ ha hb hder hsign
  obtain ⟨r,hr,he⟩ := normalized_disk_gap hμ hf (hσ.continuous.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hp h hK hc₀ hc₁ (by linarith only [hε]) hs ht
  refine ⟨min r (r*√(u⁻¹)),by positivity,?_⟩
  filter_upwards [he,eventually_ge_atTop T] with n hh hn
  have hn' := hp.positive hn
  rw [axisFluctuation_div_response μ f σ hu] at hh hn'
  have ha' := pos_of_mul_pos_right hn' (inv_pos.mpr hu).le
  refine ⟨ha',(ENNReal.ofReal_le_ofReal (min_le_left _ _)).trans (hh.trans ?_)⟩
  exact measure_mono fun _ hω => DiskGap.restore hu ha' hω

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)}

/-- Fix any two positive leg lengths. With probability bounded below,
every broken trip through the central disk costs strictly more than
the optimum by a fixed fraction of the fluctuation scale. -/
theorem transverse_lower (hW : IsWhiteNoise W P)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hs : 0 < s) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation P W f σ n
      let S := {ω | DiskGap f σ n s t A r (W ω)}
      0 < A ∧ MeasurableSet S ∧ ENNReal.ofReal r ≤ P S := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  obtain ⟨r,hr,hw⟩ := canonical_disk_gap hμ hf₀ hrad hf hI hσ ha hb hder hsign hs ht
  refine ⟨r,hr,?_⟩
  filter_upwards [hw,eventually_gt_atTop 0] with n hh hn
  have hm := diskGap_measurable hf hσ.continuous ha hb hs ht hn hh.1 r
  have he : axisFluctuation P W f σ n = axisFluctuation (P.map W) id f σ n := by
    exact canonical_axisFluctuation hW hrad hf hσ.continuous ha hb hn.le norm_e₁
  dsimp only
  rw [he]
  refine ⟨hh.1,hW.1 hm,?_⟩
  exact hh.2.trans_eq (Measure.map_apply hW.1 hm)

end FPP3
