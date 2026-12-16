module

public import FPP3.Orbit.Comparison
public import FPP3.Orbit.DyadicExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An exact test for the ordinary fluctuation exponent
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

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {u : ℝ} {e : Pt 2}

theorem exponent_transfer {D : ℝ} (hd : ∀ᶠ x in atTop, |logProfile F x - logProfile A x| ≤ D)
    (hh : Tendsto (fun n => log (F n) / log n) atTop (𝓝 κ)) :
    Tendsto (fun n => log (A n) / log n) atTop (𝓝 κ) := by
  have hz := (tendsto_const_nhds (x := D)).div_atTop tendsto_log_atTop
  have hl := hh.sub hz
  have hu := hh.add hz
  rw [sub_zero] at hl
  rw [add_zero] at hu
  have he : ∀ᶠ n in atTop, log (F n)/log n - D/log n ≤ log (A n)/log n ∧
      log (A n)/log n ≤ log (F n)/log n + D/log n := by
    filter_upwards [tendsto_log_atTop.eventually hd,eventually_gt_atTop 1] with n hn hn'
    simp only [logProfile,exp_log (zero_lt_one.trans hn'),abs_le] at hn
    rw [← sub_div,← add_div]
    exact ⟨div_le_div_of_nonneg_right (by linarith only [hn.2]) (log_pos hn').le,
      div_le_div_of_nonneg_right (by linarith only [hn.1]) (log_pos hn').le⟩
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hu (he.mono fun _ h => h.1)
    (he.mono fun _ h => h.2)

/-- There is no requirement that the growth indices agree. -/
theorem AxisPowers.average_iff (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hr : 0 < r) (hw : ∀ᶠ t in atTop, F t / A t ∈ Ioo r r⁻¹) :
    Tendsto (doublingAverage F) atTop (𝓝 κ) ↔
      Tendsto (fun n => log (A n) / log n) atTop (𝓝 κ) := by
  have hA : ∀ᶠ n in atTop, 0 < A n :=
    (eventually_ge_atTop T).mono (fun _ hn => hp.positive hn)
  have hF : ∀ᶠ n in atTop, 0 < F n := by
    filter_upwards [hw,hA] with n hn ha
    exact (div_pos_iff_of_pos_right ha).mp (hr.trans hn.1)
  obtain ⟨D,hD,he⟩ := log_profile_difference hA hr hw
  have he' : ∀ᶠ x in atTop, |logProfile A x - logProfile F x| ≤ D :=
    he.mono (fun _ hx => by rwa [abs_sub_comm])
  obtain ⟨_,hl,hu⟩ := hp.sharp hT hc
  have hl' : SharpSlope (fun x => -logProfile F x) (-lowerIndex A) := by
    apply hl.transfer hD
    filter_upwards [he'] with x hx
    rwa [neg_sub_neg]
  rw [dyadic_exponent_iff hF hl' (hu.transfer hD he)]
  exact ⟨exponent_transfer he,exponent_transfer he'⟩

/-- A test on a single dyadic sequence in one fixed direction is equivalent
to power growth of the square root of the variance at all real radii. -/
theorem midpoint_exponent_iff (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (he : ‖e‖ = 1) {g : Pt 2} (hg : ‖g‖ = 1) (k : ℝ) :
    Tendsto (doublingAverage (midpointSaving (passageMean P W f σ e))) atTop (𝓝 k) ↔
      Tendsto (fun n => log (passageAmplitude P W f σ g n) / log n) atTop (𝓝 k) := by
  obtain ⟨T,c,α,β,r,hT,hc,_,_,hr,hp,hw⟩ :=
    midpoint_comparison hW hpos hrad hf hI hσ ha hb hder hsign
  exact (hp g hg).average_iff hT hc hr (hw.mono fun _ hh => hh e g he hg)

end FPP3
