module

public import FPP3.Slow.SlowConfinementBounds
public import FPP3.Scaling.VarianceEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Tube estimates for all routes with a prescribed cost allowance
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

variable {C δ : ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {W : Ω → WhiteNoiseConfig (Pt 2)}

/-- A single random upper bound works simultaneously at all points of
all broken trips whose excess over the optimum is at most δ. -/
def AxisTube (P : Measure Ω) (W : Ω → WhiteNoiseConfig (Pt 2))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (n δ C : ℝ) : Prop :=
  ∃ U : Ω → ℝ, IsOs P 1 C U ∧ ∀ ω z,
    let T := passageTime (convolutionDensity f σ (W ω))
    T 0 z + T z (n • e₁) ≤ T 0 (n • e₁) + δ → ‖Pt.tr z‖^2 ≤ n*U ω

theorem AxisTube.enlarge {D : ℝ} (h : AxisTube P W f σ n δ C)
    (hC : 0 < C) (hD : C ≤ D) : AxisTube P W f σ n δ D := by
  obtain ⟨U,hU,hh⟩ := h
  exact ⟨U,hU.mono_scale zero_le_one hC hD,hh⟩

theorem slow_axis_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop,
      AxisTube μ id f σ (L j) (slowScale M j (L j)) (C*slowScale M j (L j)) := by
  obtain ⟨C,hC,hh⟩ := slow_canonical_tubes hμ hrad hf hσ ha hb hX h zero_lt_one zero_lt_one
  refine ⟨C,hC,?_⟩
  filter_upwards [hh 1 zero_lt_one] with j hj
  have hn := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hn
  let g := AffineIsometryEquiv.refl ℝ (Pt 2)
  have he (p : Pt 2) (z) (hz : z ∈ fiberBox p 0) :
      dist z p ≤ 1 * slowWidth M j (L j) := by
    refine (fiberBox_radius le_rfl hz).trans ?_
    rw [mul_zero,one_mul]
    exact hw.le
  obtain ⟨U,hU,_,hu⟩ := hj (L j) (L j) g _ _
    (by simp) le_rfl (by linarith only [hn]) (fiberBox_rect _ le_rfl) (fiberBox_rect _ le_rfl)
    (he _) (he _)
  have hm (p : Pt 2) : p ∈ fiberBox p 0 := fiberBox_mem rfl (dist_self _).le
  refine ⟨U,hU,fun ω z hz => ?_⟩
  exact hu ω _ (hm _) _ (hm _) z (hz.trans (add_le_add le_rfl (le_max_right _ _)))

end FPP3
