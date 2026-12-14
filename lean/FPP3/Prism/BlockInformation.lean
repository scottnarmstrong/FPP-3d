module

public import FPP3.Prism.EntropyColor
public import FPP3.Prism.ExposureBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information between two observations on a prescribed block
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

noncomputable def blockInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (S : Set ι)
    (w : WhiteNoiseConfig (Pt 2)) : ℝ :=
  spliceInformation S (terminalLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q) w)

noncomputable def meanBlockInformation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) (S : Set ι) : ℝ :=
  ∫ w, blockInformation U C A p s q S w ∂μ

theorem blockInformation_nonneg (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (hq : UnitLikelihood q) (S : Set ι)
    (w : WhiteNoiseConfig (Pt 2)) :
    0 ≤ blockInformation U C A p s q S w :=
  spliceInformation_nonneg S
    (terminalLikelihood_unit U C A _ (bridgeLikelihood_unit U C A s hq) w)

theorem integrable_blockInformation [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (hq : UnitLikelihood q) (S : Set ι) :
    Integrable (blockInformation U C A p s q S) μ := by
  have hh : UnitLikelihood (Function.uncurry (terminalLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q))) :=
    ⟨(bridgeLikelihood_unit U C A s hq).1.comp (measurable_bridgeNoise U C A _),
      fun z => (bridgeLikelihood_unit U C A s hq).2 _⟩
  exact integrable_spliceInformation S hh

theorem timeBlock_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q) :
    (∫ w, innovationInformation U C A (bridgeStep p s) (bridgeLikelihood U C A s q) w ∂μ) =
      bridgeInformation μ U C A s q - bridgeInformation μ U C A p q := by
  have ht := bridgeStep_bounds h hp' hs'
  rw [innovationInformation_integral hμ hU C A ht.1 ht.2 (bridgeLikelihood_unit U C A s hq)]
  unfold bridgeInformation
  rw [bridgeLikelihood_tower hU C A hp h hs.le hs' hq]

theorem meanBlockInformation_colored (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    {χ : Type*} (V : Finset χ) (J : χ → Set ι)
    {D : ℕ} (g : χ → ℕ) (hg : ∀ v ∈ V, g v < D)
    (hd : ∀ v ∈ V, ∀ w ∈ V, g v = g w → v ≠ w → Disjoint (J v) (J w)) :
    (∑ v ∈ V, meanBlockInformation μ U C A p s q (J v)) ≤
      D * (bridgeInformation μ U C A s q - bridgeInformation μ U C A p q) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi (v) (_ : v ∈ V) := integrable_blockInformation (μ := μ) U C A p s hq (J v)
  have hj := integrable_innovationInformation (μ := μ) U C A (bridgeStep p s)
    (bridgeLikelihood_unit U C A s hq)
  unfold meanBlockInformation
  rw [← integral_finsetSum V hi,← timeBlock_integral hμ hU C A hp hp' h hs hs' hq,
    ← integral_const_mul]
  refine integral_mono (integrable_finsetSum V hi) (hj.const_mul _) fun w => ?_
  exact spliceInformation_colored
    (terminalLikelihood_unit U C A _ (bridgeLikelihood_unit U C A s hq) w) V J g hg hd

end FPP3
