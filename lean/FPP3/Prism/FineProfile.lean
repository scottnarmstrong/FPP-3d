module

public import FPP3.Prism.FineCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized fine price is a displacement profile on the physical window
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {J : Finset (BoxGrid M)} {y : Pt 2}
variable {η θ ρ : ℝ}

theorem fine_displacement_profile (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hgap : W ≤ h)
    (hs : 0 < s) (hs' : s < 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hr : h ≤ 4 * (rowRadius n j k : ℝ))
    (hQ' : √(blockRadius n m j k*s) ≤ Q)
    (d : TripRecord n) (z : (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ))) :
    DisplacementProfile (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) m
      {i : BoxGrid M | Pt.lon (boxPoint l i) < t-4*blockRadius n m j k} (windowSchedule (boxPoint l) t n j k m) (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) s (blockRadius n m j k) f σ Q δ W c u t d z) :=
  windowPrice_profile hf hσ ha hb (cellFamily_orthogonal hU) (cellFamily_support_one hU hl)
    hD hc hW hQ hδ hδ' hs hs'.le (by linarith only [hW,hgap] : t-h ≤ t+10)
    (le_refl _) (by linarith only [hr]) hsmall hm hQ' (cutRight (boxPoint l) (exposureVariance k) (t-h))
    u d _

end FPP3
