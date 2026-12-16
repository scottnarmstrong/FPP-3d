module

public import FPP3.Scaling.ScaleField
public import FPP3.Scaling.RealOrigin
public import FPP3.Slow.SlowLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform space-time control on all large scales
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

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ρ ζ δ : ℝ}

theorem scale_windows (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hα : ρ < α) (hβ : β ≤ 1/2)
    (hK : 0 < K) (he : K * c * c₀ = 1)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (m : ℕ) (hδ : 0 < δ) (hε : 0 < ε) (hζ : 0 < ζ) :
    ∃ B η, 0 < η ∧ ∀ n : ℝ, T ≤ n →
      μ.real {ω | ¬ WindowControl
        (scaleField hf hσ hb n (K * axisFluctuation μ id f σ n) ω) m δ B η ε} ≤ ζ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  refine uniform_window_control hζ (fun N hN =>
    early_scale_field hf hσ ha hb hT hN hc₀ hK ?_ m δ hε) ?_
  · intro n hn
    exact (le_mul_of_one_le_right hc₀.le
      (axisRadius_one hf hσ ha hb (zero_le_one.trans (hT.trans hn)))).trans (hQ n hn)
  intro L hL
  let A := axisFluctuation μ id f σ
  obtain ⟨φ,hφ,hstart,henv⟩ :=
    variance_envelope hf hσ ha hb hT hc hc₀ hρ hr hα hβ hK he h hQ hL
  let P := varianceParameters A T c ρ K (L ∘ φ)
  have heq (j) : slowScale P j ((L ∘ φ) j) = K * A ((L ∘ φ) j) :=
    varianceParameters_scale (N := L ∘ φ) (j := j) T c ρ K A
      (zero_lt_one.trans_le (hT.trans (hstart j)))
  obtain ⟨ψ,ν,hψ,hν⟩ := slow_rational_limit hμ hrad hf hσ ha hb hX henv
  have law := slow_envelope_of_convergence hμ hrad hf hσ ha hb hX henv hψ hν hf₀ hm
  obtain ⟨B,η,hη,hhigh⟩ :=
    window_high_probability hμ hrad hf hσ ha hb henv hψ hν law.1.1 m hδ hε hζ
  refine ⟨φ ∘ ψ,B,η,hφ.comp hψ,hη,?_⟩
  filter_upwards [hhigh] with j hj
  change μ.real {ω | ¬ WindowControl
    (scaleField hf hσ hb ((L ∘ φ) (ψ j)) (K * A ((L ∘ φ) (ψ j))) ω) m δ B η ε} ≤ ζ
  rw [scaleField_eq (j := ψ j) (M := P) (L := L ∘ φ) hf hσ hb (heq (ψ j))]
  exact hj

end FPP3
