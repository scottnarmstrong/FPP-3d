module

public import FPP3.Orbit.SheetWindows
public import FPP3.Orbit.Ancestors
public import FPP3.Orbit.Comparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The finite-window test in the canonical continuum model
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

/-- A fixed model has one normalized family of laws for all rational
brackets. The known unconditional powers put every such family inside
the indicated interval, with strict inequalities at both ends. -/
theorem continuum_window_test (hμ : IsWhiteNoise id μ)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ (u : ℝ) (hu : 0 < u),
      let g := fun z => σ z / u
      let V := realFluctuationLaw hμ hf (hσ.continuous.div_const u)
        (div_pos ha hu) (response_bounds_div hb hu)
      let A := axisFluctuation μ id f g
      NormalizedDirection μ f g ∧
      (50/1099 < lowerIndex A ∧ lowerIndex A ≤ upperIndex A ∧ upperIndex A < 1/3) ∧
      SheetDynamics V ∧ SheetAncestors V ∧
      ∀ p q r : ℕ, 0 < r →
        let bracket := p/(r:ℝ) < lowerIndex A ∧ upperIndex A < q/(r:ℝ)
        (bracket ↔ FiniteWindows (IsScalingLimit V) zoomTwo (fun Q => savingRatio Q 2) p q r) ∧
        (bracket ↔ FiniteWindows (ReachedSheet V) doubleSheet fourSheetRatio p q r) := by
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,hc,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,hT,hN,hp,h⟩ := hw hμ hpos hrad hf hI hσ ha hb hder hsign
  obtain ⟨⟨hl,ho,hr⟩,_,_⟩ := hp.sharp hT hc
  have hβ : (1:ℝ)/3-ε < 1 := by linarith only [hε]
  have hd := h.sheet_dynamics hp hK hc₀ hc₁ hβ (fun Q hQ =>
    SpaceTimeLimits.zoom hμ hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) hT hp h hQ (by norm_num : (0:ℝ) < 2))
  have ha' := h.ancestors hd (fun Q hQ =>
    SpaceTimeLimits.zoom hμ hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) hT hp h hQ (by norm_num : (0:ℝ) < 1/2))
  refine ⟨u,hu,hN,⟨lt_of_lt_of_le (by linarith only [hε]) hl,
    ho,lt_of_le_of_lt hr (by linarith only [hε])⟩,hd,ha',?_⟩
  intro p q r hr'
  exact ⟨h.finite_windows hp hT hc hK hc₀ hc₁ hβ (fun _ hQ => (hd _ hQ).1) p q r hr',
    h.sheet_windows hp hT hc hK hc₀ hc₁ hβ hd p q r hr'⟩

end FPP3
