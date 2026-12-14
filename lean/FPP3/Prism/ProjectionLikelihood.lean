module

public import FPP3.Prism.ProjectionWeight
public import FPP3.Prism.BlockInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Identification of projected likelihoods with Gaussian time increments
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

theorem terminalLikelihood_projection (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs' : s < 1)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (w : WhiteNoiseConfig (Pt 2)) :
    normalAverage (fun _ => √(1-s)) (fun _ => √s) (terminalLikelihood U C A p q w) =
      terminalLikelihood U C A (bridgeStep p (p*s)) (bridgeLikelihood U C A (p*s) q) w := by
  have ht : p*s < 1 := (mul_lt_mul_of_pos_left hs' hp).trans_le (by simpa using hp')
  have ha : √p * √(1-s) = √(p-p*s) := by rw [← sqrt_mul hp.le,mul_sub,mul_one]
  have hb : √p * √s = √(p*s) := (sqrt_mul hp.le s).symm
  funext x
  unfold normalAverage terminalLikelihood bridgeLikelihood
  simp only [terminalLikelihood,bridgeNoise_comp hU C A ht ha hb]
  rfl

theorem terminalLikelihood_splice (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs : 0 ≤ s) (hs' : s < 1)
    (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) (S : Set ι) :
    normalAverage (projectionLeft S s) (projectionRight S s) (terminalLikelihood U C A p q w) =
      spliceAverage S (terminalLikelihood U C A (bridgeStep p (p*s)) (bridgeLikelihood U C A (p*s) q) w) := by
  rw [normalAverage_projected_unit S hs hs'.le (terminalLikelihood_unit U C A p hq w),
    terminalLikelihood_projection hU C A hp hp' hs' q w]

theorem projected_block_information (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hs : 0 ≤ s) (hs' : s < 1)
    (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) (S : Set ι) :
    atomInformation (normalVector ι)
      (normalAverage (projectionLeft S s) (projectionRight S s) (terminalLikelihood U C A p q w)) =
    blockInformation U C A p (p*s) q S w := by
  rw [terminalLikelihood_splice hU C A hp hp' hs hs' hq w S]
  rfl

theorem projected_dyadic_information (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) (S : Set ι) (k : ℕ) {d : ℕ} (hd : 0 < d) :
    atomInformation (normalVector ι)
      (normalAverage (projectionLeft S (exposureVariance d))
        (projectionRight S (exposureVariance d))
        (terminalLikelihood U C A (p*exposureVariance k) q w)) =
    blockInformation U C A (p*exposureVariance k) (p*exposureVariance (k+d)) q S w := by
  obtain ⟨hl,hu,_,_,_⟩ := scaledVariance_band hp hp' k hd
  have hs : 0 ≤ exposureVariance d := by unfold exposureVariance; positivity
  have hs' : exposureVariance d < 1 := by
    rw [exposureVariance,div_lt_one (by positivity)]
    exact one_lt_pow₀ (by norm_num) hd.ne'
  have he : (p*exposureVariance k)*exposureVariance d = p*exposureVariance (k+d) := by
    simp only [exposureVariance,pow_add]
    field_simp
  rw [projected_block_information hU C A hl hu hs hs' hq w S,he]

end FPP3
