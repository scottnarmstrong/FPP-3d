module

public import FPP3.Prism.ScaledCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The one-sided contact bound in the two-level Gaussian experiment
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

theorem fine_contact (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hR : W ≤ R)
    (hj : ∀ i ∈ J, t-4*R ≤ Pt.lon (boxPoint l i) ∧ t-h < Pt.lon (boxPoint l i) ∧
      Pt.lon (boxPoint l i) ≤ t+10)
    (hs : 0 < s) (hsp : s ≤ exposureVariance k) (hs' : s < 1)
    (hsize : √(stripEnergy f a b c D (4*R)) * √(exposureVariance k) ≤ Q/4)
    {v : BoxGrid M → ℝ} (hv : (∑ i, v i^2) ≤ 1) (hv' : ∀ i ∉ J, v i = 0) (z : (WhiteNoiseConfig (Pt 2) × ((BoxGrid M → ℝ) × (BoxGrid M → ℝ)))) :
    penalizedDisplacement (pathCurvature f a b D + 4*(stripEnergy f a b c D 1))
      (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) s R f σ Q δ W c u t (recordAt f σ n u Γ sel t z.1) (liftedState U (boxPoint l) (t+10) s z)) v
      (liftedInnovation U (boxPoint l) (t+10) s z) -
      (∑ i, scaledPrefix f σ U Γ sel G t R z.1 i * v i) ≤
      (regretAt U l f σ Q δ W c u n Γ sel k t h (coarseObservation U (boxPoint l) (t+10) (exposureVariance k) s z) +
        contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A (coarseObservation U (boxPoint l) (t+10) (exposureVariance k) s z)) / √(R*s) +
      (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u (t-h) (recordAt f σ n u Γ sel (t-h)) (coarseObservation U (boxPoint l) (t+10) (exposureVariance k) s z))^2 := by
  have hp := exposureVariance_bounds k
  have he := cellFamily_orthogonal hU
  have hx : (coarseObservation U (boxPoint l) (t+10) (exposureVariance k) s z).1 = z.1 :=
    coarseObservation_original he (boxPoint l) (t+10) hp.1 hp.2 hs.le hsp hs' z
  have hB : t-h ≤ t+10 := by linarith only [hW,hgap]
  have hvb (i : BoxGrid M) (hi : v i ≠ 0) :
      t-h < Pt.lon (boxPoint l i) ∧ Pt.lon (boxPoint l i) ≤ t+10 :=
    (hj i (by_contra fun h => hi (hv' i h))).2
  have hh := scaled_cut_contact hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hR hj hs hsp hsize
    hv hv' (coarseObservation U (boxPoint l) (t+10) (exposureVariance k) s z)
  rw [hx] at hh
  rw [penalizedDisplacement,unitFinePrice_difference he (boxPoint l) hp.1 hp.2 hB s R
    f σ Q δ W c u t (recordAt f σ n u Γ sel t z.1) z hvb,hx]
  exact hh

end FPP3
