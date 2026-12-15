module

public import FPP3.Prism.StageWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a four-term estimate with the earlier and later laws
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
variable {H K G X : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) → ℝ} {Y : WhiteNoiseConfig (Pt 2) → ℝ}
    {L : ℝ}

theorem stageWeight_bound (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hH : Measurable H) (hiH : Integrable H (μ.prod (normalVector ι)))
    (hK : Measurable K) (hiK : Integrable K (μ.prod (normalVector ι)))
    (hiY : Integrable Y μ) (hiG : Integrable G (μ.prod (normalVector ι)))
    (hn : ∀ z, 0 ≤ X z)
    (hu : ∀ z, X z ≤ L * (H (stageSwitch U C A p s z)+K (stageSwitch U C A p s z)+Y z.1+G z)) :
    (∫ z, stageWeight U C A p s q z * X z ∂(μ.prod (normalVector ι))) ≤ L *
      ((∫ z, bridgeLikelihood U C A s q z.1 * H z ∂(μ.prod (normalVector ι))) +
       (∫ z, bridgeLikelihood U C A s q z.1 * K z ∂(μ.prod (normalVector ι))) +
       (∫ z, bridgeLikelihood U C A p q z.1 * Y z.1 ∂(μ.prod (normalVector ι))) +
       (∫ z, stageWeight U C A p s q z * G z ∂(μ.prod (normalVector ι)))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hw := stageWeight_unit U C A p s hq
  have hd := stageSwitch_preserving hμ hU C A hp' h hs'
  have hh : Integrable (fun z => stageWeight U C A p s q z * H (stageSwitch U C A p s z)) (μ.prod (normalVector ι)) :=
    likelihood_mul_integrable hw ((hd.integrable_comp hiH.aestronglyMeasurable).mpr hiH)
  have hk : Integrable (fun z => stageWeight U C A p s q z * K (stageSwitch U C A p s z)) (μ.prod (normalVector ι)) :=
    likelihood_mul_integrable hw ((hd.integrable_comp hiK.aestronglyMeasurable).mpr hiK)
  have hy : Integrable (fun z => stageWeight U C A p s q z * Y z.1) (μ.prod (normalVector ι)) :=
    likelihood_mul_integrable hw ((measurePreserving_fst (μ := μ) (ν := normalVector ι)).integrable_comp
      hiY.aestronglyMeasurable |>.mpr hiY)
  have hg := likelihood_mul_integrable hw hiG
  have hh' : Integrable (fun z => stageWeight U C A p s q z * H (stageSwitch U C A p s z) + stageWeight U C A p s q z * K (stageSwitch U C A p s z)) (μ.prod (normalVector ι)) := hh.add hk
  have hh'' : Integrable (fun z => stageWeight U C A p s q z * H (stageSwitch U C A p s z) + stageWeight U C A p s q z * K (stageSwitch U C A p s z)
    + stageWeight U C A p s q z * Y z.1) (μ.prod (normalVector ι)) := hh'.add hy
  rw [← stageWeight_integral hμ hU C A hp' h hs' hq hH,
    ← stageWeight_integral hμ hU C A hp' h hs' hq hK,
    ← stageWeight_coarse hU C A hp h hs hs' hq hiY,
    ← integral_add hh hk,← integral_add hh' hy,
    ← integral_add hh'' hg,← integral_const_mul]
  refine integral_mono_of_nonneg
    (ae_of_all _ fun z => mul_nonneg (hw.2 z).1 (hn z))
    ((((hh.add hk).add hy).add hg).const_mul _) ?_
  refine ae_of_all _ fun z => ?_
  simp only
  exact (mul_le_mul_of_nonneg_left (hu z) (hw.2 z).1).trans_eq (by ring)

end FPP3
