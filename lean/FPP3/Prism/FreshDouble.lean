module

public import FPP3.Prism.FreshAverage
public import FPP3.Prism.DoubleStrip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adjacent-strip comparison at a selected record
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

theorem fresh_double_integral {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X Y Z : Ω → ℝ} {M : ℝ}
    (hx : Integrable X P) (hy : Integrable Y P) (hz : Integrable Z P)
    (h : ∀ z, (X z + Y z) / 2 - M ≤ Z z) :
    ((∫ z, X z ∂P) + (∫ z, Y z ∂P)) / 2 - M ≤ ∫ z, Z z ∂P := by
  have hi : Integrable (fun z => (X z + Y z) / 2) P := (hx.add hy).div_const 2
  have hj : Integrable (fun z => (X z + Y z) / 2 - M) P := hi.sub (integrable_const M)
  have hh := integral_mono hj hz h
  rw [integral_sub hi (integrable_const M),integral_const,probReal_univ,one_smul,
    integral_div,integral_add hx hy] at hh
  exact hh

theorem freshChangeMean_double [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hp' : p ≤ 1) {G : ℝ} (h₀ : G ≤ E) (h : E ≤ B) (h' : B ≤ A) (hr : W ≤ 4*r)
    (hG : t - 4*r ≤ G) (hS : √(p*r) ≤ Q)
    (u : ℝ) {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i}) :
    (freshChangeMean μ (fun x => x^2) U C p A B E (√(p*r)) f σ Q δ W c u t R +
      freshChangeMean μ (fun x => x^2) U C p A E G (√(p*r)) f σ Q δ W c u t R) / 2 -
      adjacentCost (stripEnergy f a b c D 4) * (√(p*r)/Q) ≤
      freshChangeMean μ (fun x => x^2) U C p A B G (√(p*(2*r))) f σ Q δ W c u t R := by
  have hr' : 0 < r := by linarith only [hW,hr]
  have hv := sqrt_pos_of_pos (mul_pos hp hr')
  have hv₂ : 0 < √(p*(2*r)) := by positivity
  have hs : Continuous (fun x : ℝ => x^2) := continuous_id.pow 2
  have hi (B E : ℝ) {v : ℝ} (hv : 0 < v) := integrable_fresh_expectation (μ := μ)
    hf hσ.continuous ha hb hU C hp.le hp' A B E hv hQ hδ hδ' W c u t hd hs
  exact fresh_double_integral (hi B E hv) (hi E G hv) (hi B G hv₂)
    (fun z => normalized_reference_double hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
      hp h₀ h h' hr hG hS u (R z.1) (cutCenter U C p A z))

end FPP3
