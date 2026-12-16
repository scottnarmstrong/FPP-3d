module

public import FPP3.Scaling.SlowChord
public import FPP3.Scaling.GridUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform approximation by earlier and later grid points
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

variable {ε δ : ℝ}

theorem GridAccess.mono {S : TimePoint → TimePoint → ℝ}
    (h : GridAccess S R k D) (he : D ≤ ε) : GridAccess S R k ε := by
  intro p hp
  obtain ⟨⟨i,hi,hu⟩,⟨j,hj,hv⟩⟩ := h p hp
  exact ⟨⟨i,hi,hu.trans he⟩,⟨j,hj,hv.trans he⟩⟩

theorem slow_grid_access (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (R : ℕ) (hε : 0 < ε) (hδ : 0 < δ) :
    ∀ᶠ k in atTop, ∀ᶠ j in atTop,
      μ.real {ω | ¬ GridAccess (slowChord f σ L M j ω) R k ε} ≤ δ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let D := 8*(b+1)+5
  let γ := slowIndex M / 2
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hD : 0 < D := by unfold D; positivity
  have hγ : 0 < γ := half_pos h.1.1
  obtain ⟨K,hK,hh⟩ :=
    slow_exponential_majorant (by linarith only [h.1.1] : 0 < slowIndex M / 4) zero_lt_one
  have hlim := (timeMesh_tendsto.const_mul
    ((4*((R:ℝ)+6)+1)^6 * (2*(2*K)))).mul_const (2:ℝ)
  rw [mul_zero,zero_mul] at hlim
  have he := timeMesh_tendsto.const_mul 8
  rw [mul_zero] at he
  obtain ⟨k₀,hel⟩ := eventually_atTop.mp (he.eventually (ge_mem_nhds zero_lt_one))
  filter_upwards [hlim.eventually (ge_mem_nhds hδ),
    (jumpBudget_tendsto D hγ).eventually (ge_mem_nhds hε),
    eventually_ge_atTop k₀] with k hk hk' hsmall
  filter_upwards [(tendsto_slowAmplitude h.1).eventually (eventually_ge_atTop 1),
    (slow_width_ratio h).eventually (ge_mem_nhds zero_lt_one)] with j hA hw
  refine le_trans (measureReal_mono ?_) (le_trans
    (gridAccess_failure (P := μ) (U := slowChord f σ L M j) (k := k) R
      (show 0 ≤ 2*K by positivity) hD hγ (slowChord_triangle hf hσ ha hb h j) ?_) hk)
  · exact fun _ hω h' => hω (h'.mono hk')
  intro l hl p q hj
  have hw' := (div_le_one (slow_length_pos h j)).mp hw
  refine (slow_grid_link hμ hrad hf hσ ha hb h hA hw' (hel l (hsmall.trans hl)) hj).trans ?_
  refine (mul_le_mul_of_nonneg_left (hh _ (pow_pos (timeMesh_pos l) 2))
    (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_
  ring

end FPP3
