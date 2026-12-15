module

public import FPP3.Prism.StagePriceIntegral
public import FPP3.Prism.RegionalRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrability of the observed heat energy of an actual price increment
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem stageWeight_dyadic (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (k : ℕ) {l : ℕ} (hl : 0 < l) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    normalAverage (fun _ => √(1-exposureVariance l)) (fun _ => √(exposureVariance l))
      (terminalLikelihood U C A (exposureVariance k) q w) x =
    stageWeight U C A (exposureVariance k) (exposureVariance (k+l)) q (w,x) := by
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds k
  rw [terminalLikelihood_projection hU C A hp hp' (exposureVariance_lt_one hl),
    ← exposureVariance_add]
  rfl

theorem profileRemainder_heat_integrable [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (β : Finset ι) (l : ℕ) (u : ℝ) (d : CrossingRecord N J) :
    Integrable (fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) =>
      heatEnergy β (1-exposureVariance l) (profileRemainder U C p v h r f σ Q δ W c u t d z.1) z.2)
      (μ.prod (normalVector ι)) := by
  have he := remainderCost_nonneg (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one)
  have hi := measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_profileRemainder hf hσ.continuous ha hb hu p v h r Q δ W c u t d)
  have ho := measurable_heatEnergy_family hi β (1-exposureVariance l)
  refine Integrable.of_bound ho.aestronglyMeasurable
    ((π/2)^2*remainderCost (stripEnergy f a b c D 1)) (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (heatEnergy_nonneg _ _ _ _)]
  have hx := profileRemainder_lip (t := t) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr hv hv' hh u d z.1
  obtain ⟨hl,hu'⟩ := exposureVariance_bounds l
  exact heatSlope_sq_block he hx (sub_nonneg.mpr hu') (sub_lt_self _ hl)
    he (S := ∅) (fun x y _ => hx x y) (fun _ _ h => h) z.2

end FPP3
