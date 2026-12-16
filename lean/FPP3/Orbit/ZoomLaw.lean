module

public import FPP3.Orbit.ScaleChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Every positive time dilation produces another subsequential law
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

noncomputable def zoomLaw (ν : ProbabilityMeasure RealField) (ht : 0 < t) :
    ProbabilityMeasure RealField :=
  ν.map (zoomField ht (fieldFluctuation ν ht))

theorem SpaceTimeLimits.zoom_sequence
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (ht : 0 < t) (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => V (L j)) atTop (𝓝 ν)) :
    Tendsto (fun j => (V (L j)).map (zoomField ht (A (t*L j) / A (L j))))
      atTop (𝓝 (zoomLaw ν ht)) := by
  obtain ⟨hp,hm,_⟩ := h.2.2 L ν hL hν
  have hr := (hm t ht).1
  have hv := (hp.2 t ht).1
  exact tendsto_dilate ht (hr.const_mul t).sqrt (hr.inv₀ hv.ne') hν

theorem SpaceTimeLimits.zoom (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T)
    (hp : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (h : SpaceTimeLimits (realFluctuationLaw hμ hf hσ ha hb)
      (axisFluctuation μ id f σ) m T K c c₀ c₁ α β ρ)
    (hν : IsScalingLimit (realFluctuationLaw hμ hf hσ ha hb) ν)
    (ht : 0 < t) :
    IsScalingLimit (realFluctuationLaw hμ hf hσ ha hb) (zoomLaw ν ht) := by
  obtain ⟨L,hL,hν⟩ := hν
  refine ⟨fun j => t*L j,Tendsto.const_mul_atTop ht hL,?_⟩
  apply (h.zoom_sequence ht hL hν).congr'
  filter_upwards [hL.eventually (eventually_ge_atTop T)] with j hj
  exact realFluctuationLaw_zoom hμ hf hσ ha hb ht (zero_lt_one.trans_le (hT.trans hj))
    (hp.positive hj)

theorem zoom_origin (ht : 0 < t) (hs : 0 < s) (X : RealField) :
    realOrigin hs (zoomField ht r X) = r⁻¹ * realOrigin (mul_pos ht hs) X := by
  simp only [realOrigin,zoomField_apply,mul_zero,smul_zero]

end FPP3
