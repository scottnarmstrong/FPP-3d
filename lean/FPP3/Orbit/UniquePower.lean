module

public import FPP3.Orbit.ZoomGroup
public import FPP3.Indices.FixedRatio
public import FPP3.Directed.OriginControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The exponent if the scaling law is unique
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
    {ρ w u v h : ℝ} {X : RealField}

variable {B : ProbabilityMeasure RealField → ℝ → ℝ} {a₁ a₂ : ℝ}

theorem PowerTests.common (h : PowerTests V B a₁ a₂) (hle : a₁ ≤ a₂)
    (ht : 1 < t) (hp : 0 < B ν t)
    (he : ∀ Q, IsScalingLimit V Q → B Q t = B ν t) :
    a₁ = a₂ ∧ B ν t = t^a₁ := by
  let k := log (B ν t) / log t
  have hx : t^k = B ν t := by
    rw [rpow_def_of_pos (zero_lt_one.trans ht)]
    unfold k
    rw [mul_div_cancel₀ _ (log_pos ht).ne',exp_log hp]
  obtain ⟨hl,hu⟩ := h.enclose (a := k) (b := k) ht (fun Q hQ => by
    rw [he Q hQ,hx]
    exact ⟨le_rfl,le_rfl⟩)
  exact ⟨le_antisymm hle (hu.trans hl),by rw [le_antisymm (hle.trans hu) hl,hx]⟩

theorem SpaceTimeLimits.unique_power (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hν : IsScalingLimit V ν) (hu : ∀ Q, IsScalingLimit V Q → Q = ν)
    (ht : 1 < t) :
    lowerIndex A = upperIndex A ∧
    fieldFluctuation ν (zero_lt_one.trans ht) = t ^ lowerIndex A := by
  have hpos := (h.profile hν).positive (zero_lt_one.trans ht)
  obtain ⟨horder,_,_⟩ := hp.sharp hT hc
  obtain ⟨he,hf⟩ := (h.variance_tests hp hT hc).common horder.2.1 ht hpos
    (fun Q hQ => by rw [hu Q hQ])
  rw [limitAmplitude,dite_eq_left (zero_lt_one.trans ht)] at hf
  exact ⟨he,hf⟩

theorem power_all_times (k : ℝ) (ν : ProbabilityMeasure RealField)
    (hu : ∀ t : ℝ, ∀ ht : 0 < t, zoomLaw ν ht = ν)
    (hp : ∀ t : ℝ, ∀ ht : 0 < t, 1 < t → fieldFluctuation ν ht = t^k)
    (ht : 0 < t) : fieldFluctuation ν ht = t^k := by
  let s := 2+1/t
  have hs : 1 < s := by unfold s; linarith only [one_div_pos.mpr ht]
  have hs' := zero_lt_one.trans hs
  have hts : 1 < t*s := by unfold s; rw [mul_add,mul_one_div,div_self ht.ne']; linarith only [ht]
  have he := zoom_amplitude ν ht hs'
  rw [hu _ ht,hp _ hs' hs,hp _ (mul_pos ht hs') hts,mul_rpow ht.le hs'.le] at he
  have hv : fieldFluctuation ν ht ≠ 0 := by
    intro hz
    rw [hz,div_zero] at he
    exact (rpow_pos_of_pos hs' k).ne' he
  exact mul_left_cancel₀ (rpow_pos_of_pos hs' k).ne'
    ((eq_div_iff hv).mp he |>.trans (mul_comm _ _))

end FPP3
