module

public import FPP3.Braids.ChordModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite mesh resolution for all unit-window chords
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}

noncomputable def spatialResolution (H D : ℝ) : ℝ :=
  1+2*D+(2*H*D+2*H^2*D^2)

theorem spatialResolution_pos (hH : 0 ≤ H) (hD : 0 < D) : 0 < spatialResolution H D := by
  unfold spatialResolution
  positivity

theorem spatialResolution_bounds (hH : 0 ≤ H) (hD : 0 < D) :
    1/spatialResolution H D ≤ (1/D)/2 ∧
    kineticSlope H (1/D) * (1/spatialResolution H D) ≤ 1 := by
  have he := spatialResolution_pos hH hD
  have hs : kineticSlope H (1/D) = 2*H*D+2*H^2*D^2 := by
    unfold kineticSlope
    field_simp
  rw [hs]
  constructor
  · rw [div_div]
    refine one_div_le_one_div_of_le (by positivity) ?_
    unfold spatialResolution
    linarith only [show 0 ≤ 2*H*D+2*H^2*D^2 by positivity]
  rw [← div_eq_mul_one_div,div_le_one he]
  exact le_add_of_nonneg_left (by positivity)

theorem explicit_chord_modulus (hc : RationalComposes X)
    (hC : CompactMinima X o (o+1) (1/(2*D)) B H)
    (hB : B ≤ H) (hH : 0 ≤ H)
    (hD : 0 < D) (hs : 0 < s)
    (h₁ : ShortCorrection X o (o+1) B (1/D) 1)
    (h₂ : ShortCorrection X o (o+1) H (1/s) 1) :
    ChordModulus X o B (1/spatialResolution H (comparisonResolution D s)) 10 := by
  let R := comparisonResolution D s
  have hR : 0 < R := comparisonResolution_pos hD hs
  have hr : 0 < 1/R := by positivity
  obtain ⟨hl,hu⟩ := comparisonResolution_bounds hD hs
  obtain ⟨hη,hk⟩ := spatialResolution_bounds hH hR
  have ha : 0 < 1/(2*D) := by positivity
  have h₃ := rational_modulus_estimate hc hC hB h₂ hr ha hl hu hη
  refine chord_modulus (α := 1/(2*D)) (r := 1/R) ?_ ?_ hr (by linarith) hB hη hk
  · rwa [show 2*(1/(2*D)) = 1/D by field_simp]
  intro a b a' b' h₀ h₁' h₂' h₃' h₄ h₅ x y p q hx hy hp hq h₆ h₇ h₈ h₉
  exact (h₃ _ _ _ _ h₀ h₁' h₂' h₃' h₄ h₅ _ _ _ _ hx hy hp hq h₆ h₇ h₈ h₉).trans
    (by linarith only [hk])

noncomputable def chordResolution (ρ C B v : ℝ) : ℝ :=
  let D := shortResolution ρ C B v
  let H := comparisonRadius (interpolationFactor ρ C * (v+32)) B D
  spatialResolution H (comparisonResolution D (shortResolution ρ C H v))

theorem chordResolution_spec (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) :
    0 < chordResolution ρ C B v ∧
    ∀ X : RationalField, RationalComposes X → ∀ o : ℚ, RationalInterpolation X o ρ C v →
      ChordModulus X o B (1/chordResolution ρ C B v) 10 := by
  have hd := shortResolution_pos hρ hC hB hv
  have hf := interpolationFactor_nonneg hρ hC
  have hk : 0 ≤ interpolationFactor ρ C * (v+32) := by positivity
  have hh := comparisonRadius_ge hk hB (shortResolution ρ C B v)
  have he := shortResolution_pos hρ hC (hB.trans hh) hv
  refine ⟨spatialResolution_pos (hB.trans hh) (comparisonResolution_pos hd he),?_⟩
  intro X hc o h
  exact explicit_chord_modulus hc
    (comparison_minima hc (rational_linear_envelope hρ hC hv h) hk hB hd)
    hh (hB.trans hh) hd he (h.short hρ hC hB hv) (h.short hρ hC (hB.trans hh) hv)

end FPP3
