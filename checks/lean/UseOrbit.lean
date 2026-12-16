module

public import FPP3.Orbit.OrdinaryExponent
public import FPP3.Orbit.Rates

/-!
# Two conditional tests for a proposed value of the exponent

The convergence assumptions below are open. Neither test assumes convergence
of a rescaled random field or identifies a possible limiting law.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Filter Real FPP3
open scoped Distributions Topology

namespace Example3D

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {e : Pt 2}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

section Tests

variable (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (he : ‖e‖ = 1)

include hW hpos hrad hf hI hσ ha hb hder hsign he

theorem doubling_prediction {R : ℝ}
    (hR : let S := midpointSaving (passageMean P W f σ e)
      Tendsto (fun n => S (2*n) / S n) atTop (𝓝 R))
    (hpower : R^29 = 128) :
    ∀ g : Pt 2, ‖g‖ = 1 →
      Tendsto (fun n => log (passageAmplitude P W f σ g n) / log n)
        atTop (𝓝 ((7:ℝ)/29)) := by
  obtain ⟨hr,hh⟩ := midpoint_ratio_exponent hW hpos hrad hf hI hσ ha hb hder hsign
    he (by norm_num : (1:ℝ) < 2) hR
  rwa [← (seven_of_power hr).mpr hpower]

theorem average_prediction :
    Tendsto (doublingAverage (midpointSaving (passageMean P W f σ e)))
      atTop (𝓝 ((7:ℝ)/29)) ↔
    ∀ g : Pt 2, ‖g‖ = 1 →
      Tendsto (fun n => log (passageAmplitude P W f σ g n) / log n)
        atTop (𝓝 ((7:ℝ)/29)) := by
  constructor
  · intro h g hg
    exact (midpoint_exponent_iff hW hpos hrad hf hI hσ ha hb hder hsign he hg _).mp h
  intro h
  exact (midpoint_exponent_iff hW hpos hrad hf hI hσ ha hb hder hsign he he _).mpr (h e he)

end Tests

end Example3D
