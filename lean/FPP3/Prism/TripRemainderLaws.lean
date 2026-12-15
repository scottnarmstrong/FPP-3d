module

public import FPP3.Prism.TripRemainder
public import FPP3.Prism.ProfileSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability and spatial support after selecting the crossing
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}

theorem measurable_tripRemainder (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) :
    Measurable (Function.uncurry (tripRemainder U l f σ Q δ W c u n Γ sel t ψ β j k)) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact measurable_selectedProfile (S := planePast 1 (1*t+12)) hy
    (regional_profileRemainder hf hσ ha hb (cellFamily_support_one hU hl)
      (exposureVariance k) (ψ*(rowRadius n j k : ℝ)) (β*(rowRadius n j k : ℝ)) (rowRadius n j k) Q δ W c u t)
    U (boxPoint l) (t+10) (exposureVariance k)

theorem tripRemainder_depends (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    DependsOn (tripRemainder U l f σ Q δ W c u n Γ sel t ψ β j k z) (↑(ageStrip (boxPoint l : BoxGrid M → Pt 2) t (-10) (β*(rowRadius n j k : ℝ))) : Set (BoxGrid M)) := by
  have hr : 0 ≤ (rowRadius n j k : ℝ) := by positivity
  have hv₀ := mul_nonneg (zero_le_one.trans hψ) hr
  have hv₁ := mul_le_mul_of_nonneg_right hβ hr
  exact profileRemainder_depends hv₀ hv₁ _ _ _ _ _ _ _ _ _ _ _ _ _ _

theorem tripRemainder_lip (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    EuclideanLipSq (remainderCost (stripEnergy f a b c D 1)) (tripRemainder U l f σ Q δ W c u n Γ sel t ψ β j k z) := by
  have hr : 0 ≤ (rowRadius n j k : ℝ) := by positivity
  have hv₀ := mul_nonneg (zero_le_one.trans hψ) hr
  have hv₁ := mul_le_mul_of_nonneg_right hβ hr
  exact profileRemainder_lip hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hl) (fun z => (hD z).1) hc hW hQ hδ hδ' (exposureVariance_bounds k).1
    (hsmall.trans (blockRadius_le n (youngLevel n) j k)) hv₀ hv₁
    (mul_le_mul_of_nonneg_right hβ' hr) u _ _

theorem tripRemainder_age (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (m : ℕ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    UnobservedLipSq (remainderCost (stripEnergy f a b c D 1) * exposureVariance m)
      (ageWindow (boxPoint l) t n m j k) (tripRemainder U l f σ Q δ W c u n Γ sel t ψ β j k z) := by
  have hr : 0 ≤ (rowRadius n j k : ℝ) := by positivity
  have hv₀ := mul_nonneg (zero_le_one.trans hψ) hr
  have hv₁ := mul_le_mul_of_nonneg_right hβ hr
  exact profileRemainder_age hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hl) (fun z => (hD z).1) hc hW hQ hδ hδ' (exposureVariance_bounds k).1
    hsmall hv₀ hv₁ (mul_le_mul_of_nonneg_right hβ' hr) m u _ _

end FPP3
