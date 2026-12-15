module

public import FPP3.Prism.IntervalSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A decaying Young parameter on the dyadic age intervals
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

theorem interval_proxy (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (n : ℝ) (u : ℝ)
    (hh : h = β * (rowRadius n j k : ℝ)) (hτ : τ ∈ Ioo (0:ℝ) 1) (hη : 0 < η) (m : ℕ) :
    (-τ/√(blockRadius n m j k))*priceDriftBlock μ (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (t-h)
      (exposureVariance k) (τ^4*exposureVariance k) (driftStrip (boxPoint l) t n h (rowRadius n j k) m) f σ Q δ W c u t ≤
      prefixProxy μ U l f σ u n Γ sel G t (τ^4) β m j k + (1/(η*ageWeight m/128))*prefixEnergy μ U l f σ u n Γ sel t (τ^4) β m j k +
      ((η*ageWeight m/128)*τ^2)*recordSlopeError μ (normalVector (BoxGrid M)) (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (τ^4*exposureVariance k) (driftStrip (boxPoint l) t n h (rowRadius n j k) m)
      (scaledPrefix f σ U Γ sel G t (blockRadius n m j k)) (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) (τ^4*exposureVariance k) (blockRadius n m j k) f σ Q δ W c u t) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨_,_,hs,_,hs'⟩ := quartic_exposure hτ k
  have hw := ageWeight_pos m
  have hb' := scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg (blockRadius n m j k)
  have he := priceDriftBlock_le (μ := μ) (cellFamily_orthogonal hU)
    hf hσ.continuous ha hb (cellFamily_support_one hU hl) (le_refl (t+10)) hs hs'.le
    (blockRadius_pos n m j k) hQ hδ hδ' hb' (τ := τ) ⟨hτ.1.le,hτ.2.le⟩
    (by positivity : 0 < (η*ageWeight m/128)) (driftStrip (boxPoint l) t n h (rowRadius n j k) m)
    (recordAt f σ n u Γ sel t) (t-h) (exposureVariance k) W c u
  subst h
  exact he

end FPP3
