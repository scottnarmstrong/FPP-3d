module

public import FPP3.Prism.ConeLipschitz
public import FPP3.Prism.PriceProfile
import Mathlib.Tactic.Linarith

/-!
# Lipschitz bound in the mean coordinates

A displacement of the mean gives the same displacement on each
fresh sample. Only the ages of the active coordinates matter.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c W t D R : ℝ}
  {C : ι → Pt 2} {v : ι → ℝ} {y : Pt 2}
  {Q δ u : ℝ} {N J : ℕ}

theorem meanPrice_shift {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G : Ω → ℝ} {a : ℝ}
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hF : Measurable F) (hG : Measurable G) (ha : 0 ≤ a)
    (h : ∀ ω, |G ω - F ω| ≤ a) : |meanPrice P Q δ G - meanPrice P Q δ F| ≤ a := by
  refine abs_le.mpr ⟨?_,?_⟩
  · rw [neg_le,neg_sub,sub_le_iff_le_add']
    exact meanPrice_compare hQ hδ hδ' hG hF ha fun ω => by
      linarith only [(abs_le.mp (h ω)).1]
  rw [sub_le_iff_le_add']
  exact meanPrice_compare hQ hδ hδ' hF hG ha fun ω => by
    linarith only [(abs_le.mp (h ω)).2]

theorem measurable_fresh_slice {Ω Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Y]
    {F : Ω → Y → ℝ} (h : Measurable (Function.uncurry F)) (x : Ω) : Measurable (F x) :=
  h.comp (measurable_prodMk_left (x := x))

theorem profileResidual_shift_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hR : W ≤ R)
    (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (z : ι → ℝ) :
    |profileResidual U r f σ W c u t d (noiseShift U ν v) z -
      profileResidual U r f σ W c u t d ν z| ≤
        √(stripEnergy f a b c D R * (∑ i, v i ^ 2)) := by
  rw [profileResidual_shift,profileResidual,coneResidual,coneResidual,sub_sub_sub_cancel_right]
  exact conePrice_shift hf hσ ha hb hU hu hD hc hW hR hv _

theorem priceProfile_shift (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hR : W ≤ R)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hv : ∀ i, v i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    |priceProfile U r f σ Q δ W c u t d (noiseShift U ν v) -
      priceProfile U r f σ Q δ W c u t d ν| ≤
        √(stripEnergy f a b c D R * (∑ i, v i ^ 2)) := by
  have hm (w) : Measurable (profileResidual U r f σ W c u t d w) :=
    measurable_fresh_slice (measurable_profileResidual hf hσ.continuous ha hb U r W c u t d) w
  exact meanPrice_shift hQ hδ hδ' (hm ν) (hm _) (sqrt_nonneg _)
    (profileResidual_shift_bound hf hσ ha hb hU hu hD hc hW hR hv r u d ν)

end FPP3
