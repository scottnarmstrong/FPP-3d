module

public import FPP3.Directed.AxisTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Passing a transverse upper bound from good subsequences to the whole half-line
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

variable {M : SlowParameters} {L : ℕ → ℝ}
    {s n r T K c c₀ c₁ α β ε : ℝ}

variable {ρ : ℝ}

theorem variance_axis_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hT : 1 ≤ T)
    (hc : 0 < c) (hc₀ : 0 < c₀) (hρ : 0 < ρ) (hr : ρ ≤ 1/100)
    (hα : ρ < α) (hβ : β ≤ 1/2) (hK : 0 < K) (he : K*c*c₀ = 1)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation μ id f σ n
      AxisTube μ id f σ n (K*A) (C*A) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  by_contra hbad
  simp only [eventually_atTop] at hbad
  push Not at hbad
  choose L hL hx using fun j : ℕ => hbad ((j:ℝ)+1) (by positivity) (j:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨φ,hφ,hj,hv⟩ :=
    variance_envelope hf hσ ha hb hT hc hc₀ hρ hr hα hβ hK he h hQ hl
  obtain ⟨C,hC,hh⟩ := slow_axis_tubes hμ hrad hf hσ ha hb hX hv
  obtain ⟨j,h₁,h₂⟩ :=
    (hh.and ((tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop).eventually
      (eventually_ge_atTop (C*K)))).exists
  have hn := slow_length_pos hv j
  have hA := h.positive (hj j)
  rw [varianceParameters_scale T c ρ K _ hn,← mul_assoc] at h₁
  exact hx (φ j) (h₁.enlarge (mul_pos (mul_pos hC hK) hA)
    (mul_le_mul_of_nonneg_right (h₂.trans (le_add_of_nonneg_right zero_le_one)) hA.le))

end FPP3
