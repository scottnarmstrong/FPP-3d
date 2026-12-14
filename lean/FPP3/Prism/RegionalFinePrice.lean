module

public import FPP3.Prism.FinePrice
public import FPP3.Prism.RegionalReference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regional measurability at both observation levels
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

theorem regional_joint_innovation (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10) (p : ℝ) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))] (cutInnovation U C p A) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  refine Measurable.of_eval fun i => ?_
  simp only [cutInnovation,noiseObservation,normalPair,Pi.sub_apply,Pi.mul_apply,noiseVector]
  rcases cut_observed hu hA p i with h | ⟨hl,hr⟩
  · exact (((regionInfo_eval h).comp measurable_fst).const_mul _).sub
      (((measurable_pi_apply i).comp measurable_snd).const_mul _)
  simp only [hl,hr,one_mul,zero_mul,zero_sub]
  exact ((measurable_pi_apply i).comp measurable_snd).neg

theorem regional_fineCenter (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10) (B p s : ℝ) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ)),crossingInfo 1 t 12] (fineCenter U C A B p s) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  have hh : Measurable (fun w : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) => (noiseObservation U (cutLeft C (bridgeStep p s) A) (cutRight C (bridgeStep p s) A) w).1) :=
    regional_noiseObservation (cut_observed hu hA _) measurable_fst measurable_snd
  have hi := regional_joint_innovation hu hA (bridgeStep p s)
  have he := (regional_observedCenter hu hA p).comp hh
  exact regional_noiseShift he (measurable_const.mul hi) U

theorem regional_finePrice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (B p s Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable[((crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (finePrice U C A B p s f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  have he := regional_fineCenter hu hA B p s
  have hi : Measurable (fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) × (ι → ℝ) =>
      revealNoise U C s A B (fineCenter U C A B p s z.1) z.2) :=
    regional_noiseShift (he.comp measurable_fst) (measurable_const.mul measurable_snd) U
  exact (regional_priceProfile hf hσ ha hb U (cutRight C p B) Q δ W c u t d).comp hi

theorem regional_unitFinePrice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (B p s R Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable[((crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (unitFinePrice U C A B p s R f σ Q δ W c u t d)) :=
  (regional_finePrice hf hσ ha hb hu hA B p s Q δ W c u d).const_mul _

end FPP3
