module

public import FPP3.Orbit.UniquePower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Full-sequence convergence forces exact scaling at every positive time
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

/-- The transformation zoomLaw rescales time by t, cost by its fluctuation
at time t, and transverse displacements by the geometric mean of these two
factors. The identity below is an identity of probability laws. -/
theorem SpaceTimeLimits.self_similar (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c)
    (hp : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (h : SpaceTimeLimits (realFluctuationLaw hμ hf hσ ha hb)
      (axisFluctuation μ id f σ) m T K c c₀ c₁ α β ρ)
    (hv : Tendsto (realFluctuationLaw hμ hf hσ ha hb) atTop (𝓝 ν)) :
    let A := axisFluctuation μ id f σ
    let k := lowerIndex A
    upperIndex A = k ∧ Tendsto (fun n => log (A n) / log n) atTop (𝓝 k) ∧
    ∀ t : ℝ, ∀ ht : 0 < t, zoomLaw ν ht = ν ∧
      fieldFluctuation ν ht = t^k ∧ fieldBias ν ht = t^k * fieldBias ν zero_lt_one := by
  let V := realFluctuationLaw hμ hf hσ ha hb
  let k := lowerIndex (axisFluctuation μ id f σ)
  have hν : IsScalingLimit V ν :=
    ⟨fun j => (j:ℝ),tendsto_natCast_atTop_atTop,hv.comp tendsto_natCast_atTop_atTop⟩
  have hu : ∀ Q, IsScalingLimit V Q → Q = ν := by
    rintro Q ⟨L,hL,hQ⟩
    exact tendsto_nhds_unique hQ (hv.comp hL)
  have hz (t : ℝ) (ht : 0 < t) : zoomLaw ν ht = ν :=
    hu _ (SpaceTimeLimits.zoom hμ hf hσ ha hb hT hp h hν ht)
  have he := (h.unique_power hp hT hc hν hu (t := 2) (by norm_num)).1.symm
  refine ⟨he,hp.exponent hT hc rfl he,?_⟩
  intro t ht
  have hh := power_all_times k ν hz
    (fun s _ hs => (h.unique_power hp hT hc hν hu hs).2) ht
  refine ⟨hz t ht,hh,?_⟩
  have hs := zoom_bias ν ht zero_lt_one
  simp only [hz,mul_one,hh] at hs
  rw [mul_comm]
  exact ((eq_div_iff (rpow_pos_of_pos ht k).ne').mp hs).symm

end FPP3
