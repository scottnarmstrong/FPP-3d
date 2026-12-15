module

public import FPP3.Prism.GaussianGapRotation
public import FPP3.Prism.StageSwitch
public import FPP3.Prism.InformationTransport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing the conditioning variance in one Gaussian bridge
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}
variable {M L θ α t n : ℝ} {j k : ℕ}
variable {H : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    {g : WhiteNoiseConfig (Pt 2) → ι → ℝ} {τ : ℝ}


theorem half_bridge_gap (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) {F : (ι → ℝ) → ℝ}
    (hm : Measurable F) (hi : Integrable F (normalVector ι)) :
    innovationGap U C A p q w (heatAverage (1/2) F) =
      ∫ y, innovationGap U C A (p/2) q (bridgeNoise U C A (bridgeStep p (p/2)) w y) F ∂normalVector ι := by
  have ha : √p * √(1/2) = √(p-p/2) := by
    rw [← sqrt_mul hp.le]
    congr 1
    ring
  have hb : √p * √(1/2) = √(p/2) := by
    rw [← sqrt_mul hp.le]
    congr 1
    ring
  have he := normalAverage_gap_rotation (cosine_heat_unit (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num)) (terminalLikelihood_unit U C A p hq w) hm hi
  refine he.trans (integral_congr_ae (ae_of_all _ fun y => ?_))
  refine congrArg (fun r => likelihoodGap (normalVector ι) r F) ?_
  funext x
  dsimp only [terminalLikelihood]
  rw [bridgeNoise_comp hU C A (by linarith only [hp'] : p/2 < 1) ha hb]
  refine congrArg (fun z => q (bridgeNoise U C A p w z)) ?_
  funext i
  simp only [normalMix,Pi.add_apply,Pi.mul_apply,mixNormals,Pi.smul_apply,smul_eq_mul,
    show (1:ℝ)-1/2=1/2 by ring,add_comm]

theorem measurable_innovationGap_pair {Ω : Type*} [MeasurableSpace Ω]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {F : Ω → (ι → ℝ) → ℝ}
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hw : Measurable W) (hm : Measurable (Function.uncurry F)) :
    Measurable (fun z => innovationGap U C A p q (W z) (F z)) := by
  have he : Measurable (fun z : Ω × (ι → ℝ) => terminalLikelihood U C A p q (W z.1) z.2) :=
    hq.1.comp ((measurable_bridgeNoise U C A p).comp ((hw.comp measurable_fst).prodMk measurable_snd))
  exact (he.mul hm).stronglyMeasurable.integral_prod_right'.measurable.sub
    (((measurable_bridgeLikelihood U C A p hq.1).comp hw).mul
      hm.stronglyMeasurable.integral_prod_right'.measurable)

theorem bounded_innovationGap_integrable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} {F : Ω → (ι → ℝ) → ℝ}
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hw : Measurable W) (hm : Measurable (Function.uncurry F))
    (hb : ∀ z x, |F z x| ≤ M) :
    Integrable (fun z => innovationGap U C A p q (W z) (F z)) P :=
  bounded_integrable_real (measurable_innovationGap_pair U C A p hq hw hm)
    (M := M+M) (fun z => likelihoodGap_bound (normalVector ι)
      (terminalLikelihood_unit U C A p hq (W z)) (hm.comp measurable_prodMk_left) (hb z))

end FPP3
