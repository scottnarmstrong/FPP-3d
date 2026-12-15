module

public import FPP3.Prism.AdjacentCorrection
public import FPP3.Prism.ColumnFreshLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian correction at a single observation in the column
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
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

theorem columnEnergy_at (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    columnEnergy U l f σ Q δ W c u n Γ sel ψ β x z =
      profileEnergy U (boxPoint l) (exposureVariance x.2.1) (ψ*entryRadius n x) (β*entryRadius n x) (entryRadius n x) f σ Q δ W c u (entryPlane n x) (recordAt f σ n u Γ sel (entryPlane n x) z.1) (bridgeNoise U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) z.1 z.2) := rfl

theorem columnEnergy_next (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    columnEnergy U l f σ Q δ W c u n Γ sel 1 2 (nextRowEntry x) z =
      profileEnergy U (boxPoint l) (exposureVariance x.2.1) (2*entryRadius n x) (4*entryRadius n x) (2*entryRadius n x) f σ Q δ W c u (entryPlane n x) (recordAt f σ n u Γ sel (entryPlane n x) z.1) (bridgeNoise U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1) z.1 z.2) := by
  rw [columnEnergy_at,nextRowEntry_radius,one_mul,
    show 2*(2*entryRadius n x) = 4*entryRadius n x by ring]
  rfl

theorem column_correction_step (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hW' : W ≤ entryRadius n x) (hk : firstDepthIndex n ≤ x.2.1)
    (hγ : rowSize n x.2.2 ≤ Q) (hτ : 0 < τ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (u : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel 1 2 (nextRowEntry x) z) ≤
      (gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel 2 3 x z) + gaussianCorrection τ (columnEnergy U l f σ Q δ W c u n Γ sel 3 4 x z))/2 +
      (((π/2)^2*(16*stripEnergy f a b c D 1)) + 2*((π/2)^2 * stripEnergy f a b c D 4 / 2)^2) * (rowSize n x.2.2/Q)/2 := by
  have he : √(exposureVariance x.2.1 * entryRadius n x) = rowSize n x.2.2 :=
    rowSize_eq hk _
  have hr := (entryRadius_pos n x).le
  have hw : W ≤ 4*entryRadius n x := by linarith only [hW',hr]
  rw [columnEnergy_next,columnEnergy_at,columnEnergy_at,← he]
  exact adjacent_profile_correction hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hl) (fun v => (hD v).1) hc hW hQ hδ hδ'
    (exposureVariance_bounds x.2.1).1 hw (by positivity)
    (by linarith only [hr]) (by linarith only [hr]) le_rfl (he.le.trans hγ) hτ _ _ _ _

end FPP3
