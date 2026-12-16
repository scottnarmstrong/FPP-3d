module

public import FPP3.Scaling.WindowGrid
public import FPP3.Scaling.GridTransfer
public import FPP3.Scaling.GridApproximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Control of whole compact windows along a weakly convergent rational subsequence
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {α B η ε δ : ℝ}

theorem window_high_probability (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X) (R : ℕ)
    (hα : 0 < α) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ᶠ j in atTop,
      μ.real {ω | ¬ WindowControl (realSlowField hf hσ hb L M (φ j) ω) R α B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let ε' := ε/5
  have hp : 0 < ε' := by unfold ε'; positivity
  obtain ⟨B,η,hη,hh⟩ :=
    grid_control_transfer hμ hf hσ ha hb hν hr R (half_pos hα) hp (half_pos hδ)
  have he (m : ℝ) : Tendsto (fun k => m * timeMesh k) atTop (𝓝 0) := by
    simpa only [mul_zero] using timeMesh_tendsto.const_mul m
  obtain ⟨k,ha',h₁,h₂,h₃⟩ :=
    ((slow_grid_access hμ hrad hf hσ ha hb h R hp (half_pos hδ)).and
      (((he 7).eventually (ge_mem_nhds zero_lt_one)).and
      (((he 14).eventually (ge_mem_nhds (half_pos hα))).and
      ((he 14).eventually (ge_mem_nhds (half_pos hη)))))).exists
  refine ⟨B+2*ε',η/2,half_pos hη,?_⟩
  filter_upwards [hφ.tendsto_atTop.eventually ha',hh k] with j hj hj'
  refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans
    ((add_le_add hj hj').trans_eq (add_halves δ)))
  intro ω hω
  by_contra hn
  simp only [Set.mem_union,Set.mem_ofPred_eq,not_or,not_not] at hn
  obtain ⟨hg,hc⟩ := hn
  have hl := window_of_grid (slowChord_triangle hf hσ ha hb h (φ j) ω)
    hg hc (slow_grid_cost hf hσ hb L M (φ j) ω (half_pos hα))
    h₁ h₂ h₃
  rw [show 2*(α/2) = α by ring,
    show 5*ε' = ε by unfold ε'; ring] at hl
  exact hω hl

end FPP3
