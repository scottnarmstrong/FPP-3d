module

public import FPP3.Prism.DiscountedInformation
public import FPP3.Prism.GaussianProjectionLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One step of the finite entropy recursion

Reveal half of the terminal innovation. The entropy cost of the
fresh projection is precisely the one-step information increment.
The remaining discrepancy is a new problem with half the squared
Lipschitz bound and with the normalized observation updated.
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
  {F : (ι → ℝ) → ℝ} {L t : ℝ}

noncomputable def innovationGap (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (F : (ι → ℝ) → ℝ) : ℝ :=
  likelihoodGap (normalVector ι) (terminalLikelihood U C A p q w) F

noncomputable def halfMix (z : (ι → ℝ) × (ι → ℝ)) : ι → ℝ :=
  mixNormals (√(1/2)) (√(1/2)) z.1 z.2

theorem halfMix_likelihood (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (q : WhiteNoiseConfig (Pt 2) → ℝ) (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    (fun y => (terminalLikelihood U C A p q w ∘ halfMix) (x,y)) =
      terminalLikelihood U C A (p/2) q (bridgeNoise U C A (halfBridge p) w x) := by
  funext y
  rw [terminalLikelihood,halfBridge_comp hU C A hp hp']
  rfl

theorem halfMix_projection (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (q : WhiteNoiseConfig (Pt 2) → ℝ) (w : WhiteNoiseConfig (Pt 2)) :
    projectInput (normalVector ι) (terminalLikelihood U C A p q w ∘ halfMix) =
      terminalLikelihood U C A (halfBridge p) (bridgeLikelihood U C A (p/2) q) w := by
  funext x
  exact congrArg (fun f => ∫ y, f y ∂normalVector ι) (halfMix_likelihood hU C A hp hp' q w x)

theorem halfGap_chain (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    let g := fun x => innovationGap U C A (p/2) q (bridgeNoise U C A (halfBridge p) w x)
      (fun y => F (halfMix (x,y)))
    Integrable g (normalVector ι) ∧ innovationGap U C A p q w F =
      innovationGap U C A (halfBridge p) (bridgeLikelihood U C A (p/2) q) w
        (projectInput (normalVector ι) (F ∘ halfMix)) + ∫ x, g x ∂normalVector ι := by
  intro g
  let G := normalVector ι
  let M := terminalLikelihood U C A p q w
  have hm : UnitLikelihood M := terminalLikelihood_unit U C A p hq w
  have he : MeasurePreserving halfMix (G.prod G) G := halfMix_preserving ι
  have hi : Integrable (F ∘ halfMix) (G.prod G) := by
    have hh := (euclideanLipSq_memLp hL hf).integrable (by norm_num)
    exact (he.integrable_comp hh.aestronglyMeasurable).mpr hh
  have hh : (fun x => likelihoodGap G (fun y => (M ∘ halfMix) (x,y))
      (fun y => (F ∘ halfMix) (x,y))) = g := by
    funext x
    unfold M
    rw [halfMix_likelihood hU C A hp hp' q w x]
    rfl
  have hk := likelihood_preserving he.measurable hm
  have hj := integrable_slice_gap hk hi
  have hu := likelihoodGap_chain hk hi
  rw [hh] at hj hu
  rw [likelihoodGap_preserving he hm (euclideanLipSq_lipschitz hL hf).continuous.measurable,
    halfMix_projection hU C A hp hp' q w] at hu
  exact ⟨hj,hu⟩

theorem halfGap_step (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 < t) :
    let g := fun x => innovationGap U C A (p/2) q (bridgeNoise U C A (halfBridge p) w x)
      (fun y => F (halfMix (x,y)))
    Integrable g (normalVector ι) ∧ innovationGap U C A p q w F ≤
      dyadicInformation U C A p q w / t +
        ((π/2)^2 * L * t / 4) * bridgeLikelihood U C A p q w + ∫ x, g x ∂normalVector ι := by
  obtain ⟨hi,hh⟩ := halfGap_chain hU C A hp hp' hq w hL hf
  refine ⟨hi,hh.trans_le (add_le_add ?_ le_rfl)⟩
  have hm := terminalLikelihood_unit U C A (halfBridge p) (bridgeLikelihood_unit U C A (p/2) hq) w
  have hl := mixNormals_projection_lipschitz hL hf (√(1/2)) (√(1/2))
  have he := gaussian_likelihood_gap hm (by positivity) hl ht
  rw [sq_sqrt (by norm_num)] at he
  refine he.trans_eq ?_
  rw [← halfBridge_likelihood hU C A hp hp' hq]
  unfold dyadicInformation innovationInformation
  unfold bridgeLikelihood
  ring

end FPP3
