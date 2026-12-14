module

public import FPP3.Prism.WeightedBlock
public import FPP3.Prism.BridgeMark
public import FPP3.Prism.RegionalTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The observed path mark and its deterministic block bounds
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
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}

theorem regional_bridgeNoise (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S) :
    Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ)),regionInfo S]
      (Function.uncurry (bridgeNoise U C A p)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact regional_noiseObservation hC measurable_fst measurable_snd

theorem regional_bridgeMark (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hq : Measurable[regionInfo S] q) {G : WhiteNoiseConfig (Pt 2) → ℝ}
    (hg : Measurable[regionInfo S] G) :
    Measurable[regionInfo S] (bridgeMark U C A p q G) := by
  have hh := regional_bridgeNoise hC
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  have hi := (hq.comp hh).stronglyMeasurable.integral_prod_right' (ν := normalVector ι)
  have hj := ((hq.mul hg).comp hh).stronglyMeasurable.integral_prod_right' (ν := normalVector ι)
  exact hj.measurable.div hi.measurable

theorem bridgeMark_block (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (hf : Measurable F) (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R)
    (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ J, (bridgeMark U C A p q (fun x => F x i) w)^2) ≤ R :=
  weightedMean_block (normalVector ι) (terminalLikelihood_unit U C A p hq w)
    (hf.comp ((measurable_bridgeNoise U C A p).comp (measurable_prodMk_left (x := w))))
    hR (fun _ => hb _)

noncomputable def recordBridgeMark (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (S : Set (Pt 2)) (Y : WhiteNoiseConfig (Pt 2) → β) (d : β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) : ℝ :=
  bridgeMark U C A p (recordLikelihood μ (regionInfo S) Y d) (fun x => recordMark μ (regionInfo S) Y d F x i) w

theorem regional_recordBridgeMark (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S) :
    Measurable[regionInfo S] (recordBridgeMark μ S Y d U C A p F) := by
  have hh : Measurable[regionInfo S] (recordMark μ (regionInfo S) Y d F) := regional_recordMark
  have he : Measurable[regionInfo S] (recordLikelihood μ (regionInfo S) Y d) := regional_recordLikelihood
  refine @Measurable.of_eval _ ι (fun _ => ℝ) (regionInfo S) _ _ fun i => ?_
  exact regional_bridgeMark hC he ((measurable_pi_apply i).comp hh)

theorem recordBridgeMark_block (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R)
    (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ J, recordBridgeMark μ S Y d U C A p F w i^2) ≤ R := by
  have hh : Measurable[regionInfo S] (recordMark μ (regionInfo S) Y d F) := regional_recordMark
  exact bridgeMark_block U C A p (recordLikelihood_unit (regionInfo_le S) d)
    (hh.mono (regionInfo_le S) le_rfl) hR (recordMark_sq hR hb) w

end FPP3
