module

public import FPP3.Prism.StageSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The initial slope is measurable before the intermediate innovation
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

theorem fineCenter_initial (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    fineCenter U C A B p p z = observedCenter U C p A z.1 := by
  change revealNoise U C (p-p) A B (observedCenter U C p A
    (stageSwitch U C A p p z).1) (stageSwitch U C A p p z).2 = _
  have he : cutIncrement C 0 A B = 0 := by
    funext i; simp [cutIncrement,cutRight]
  rw [stageSwitch_same,sub_self,revealNoise,he,zero_mul]
  simp [noiseShift]

theorem stageSlope_initial (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p R : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) (β : Finset ι)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    stageSlope U C A B p p R q F β f σ Q δ W c u t d z = stageSlope U C A B p p R q F β f σ Q δ W c u t d (z.1,0) := by
  have he : unitFinePrice U C A B p p R f σ Q δ W c u t d z = unitFinePrice U C A B p p R f σ Q δ W c u t d (z.1,0) := by
    funext x
    rw [unitFinePrice,unitFinePrice,finePrice,finePrice,fineCenter_initial,fineCenter_initial]
  rw [stageSlope,stageSlope,he]

theorem initialSlope_integrable [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hq : UnitLikelihood q)
    (hF : Measurable F) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    (β : Finset ι) (B p R W c u : ℝ) (d : CrossingRecord N J) :
    Integrable (fun w => stageSlope U C A B p p R q F β f σ Q δ W c u t d (w,0)) μ := by
  have hi := stageSlope_integrable (μ := μ) hf hσ ha hb hu hA hQ hδ hδ' hq hF hL hF' β B p p R W c u d
  let Y := fun w => stageSlope U C A B p p R q F β f σ Q δ W c u t d (w,0)
  have hh : Measurable Y := (measurable_stageSlope hf hσ ha hb hu hA hq hF
    β B p p R Q δ W c u d).comp (measurable_id.prodMk measurable_const)
  apply ((measurePreserving_fst (μ := μ) (ν := normalVector ι)).integrable_comp
    hh.aestronglyMeasurable).mp
  exact hi.congr (ae_of_all _ (fun z => stageSlope_initial U C A B p R q F β
    f σ Q δ W c u t d z))

end FPP3
