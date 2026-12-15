module

public import FPP3.Prism.ProfileIncrementActual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact price transfer on one array entry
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

theorem entryCosineGap_actual (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) (hψ : 0 ≤ ψ) (x : ℕ × ℕ × ℕ) (τ : ℝ) :
    entryCosineGap μ U l f σ Q δ W c u n Γ sel ψ (ψ+1) τ x =
      tripActual μ (cosineTest τ) U l f σ Q δ W c u n Γ sel x.1 x.2.1 (ψ*entryRadius n x) (entryRadius n x) -
      tripFresh μ (cosineTest τ) U l f σ Q δ W c u n Γ sel x.1 x.2.1 (ψ*entryRadius n x) (entryRadius n x) := by
  have hd : ∀ i, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = i} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hr := (entryRadius_pos n x).le
  have he := profileCosine_actual (r := entryRadius n x) (Q := Q) (δ := δ) (W := W) (c := c) (u := u)
    (t := entryPlane n x) (h := (ψ+1)*entryRadius n x)
    hμ (cellFamily_orthogonal hU) (boxPoint l)
    (exposureVariance_bounds x.2.1).1.le (exposureVariance_bounds x.2.1).2 (mul_nonneg hψ hr)
    (mul_le_mul_of_nonneg_right (by linarith only : ψ ≤ ψ+1) hr) hd
    (measurable_entryIncrement hU hl hf hσ ha hb) τ
  rw [show (ψ+1)*entryRadius n x = ψ*entryRadius n x + entryRadius n x by ring] at he
  dsimp only [tripActual,tripFresh,entryCosineGap,recordGap,entryIncrement]
  rw [show (ψ+1)*entryRadius n x = ψ*entryRadius n x + entryRadius n x by ring]
  exact he

theorem entryCosineGap_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (h₁ : (∑ x ∈ arrayEntries n J, |recordGap μ U l f σ u n Γ sel (entryCosineDifference U l f σ Q δ W c u n ψ β τ) x|) ≤ arrayVolume n * (ε/2))
    (h₂ : (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x|) ≤ arrayVolume n * (ε/2)) :
    (∑ x ∈ arrayEntries n J, |entryCosineGap μ U l f σ Q δ W c u n Γ sel ψ β τ x|) ≤ arrayVolume n * ε := by
  refine le_trans ?_ ((add_le_add h₁ h₂).trans_eq (by ring))
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun x _ => ?_
  rw [entryCosineGap_split hμ hU hl hf hσ ha hb hsel]
  simpa only [sub_zero] using abs_sub_le (entryCosineGap μ U l f σ Q δ W c u n Γ sel ψ β τ x) (entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPriceSlope U l f σ Q δ W c u n ψ β) x) 0

end FPP3
