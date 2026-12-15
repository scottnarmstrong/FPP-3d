module

public import FPP3.Prism.StageMarks
public import FPP3.Prism.StageEnergy
public import FPP3.Prism.PriceDriftBlock
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional slope errors in the two-stage experiment
-/

@[expose] public section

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

noncomputable def stageSlope (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s R : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) (β : Finset ι)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) : ℝ :=
  slopeError β (unitFinePrice U C A B p s R f σ Q δ W c u t d z) (bridgeMarks U C A s q F z.1)

noncomputable def atomSlope (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s R : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) (β : Finset ι)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) : ℝ :=
  ∫ z, bridgeLikelihood U C A s q z.1 *
    stageSlope U C A B p s R q F β f σ Q δ W c u t d z ∂(μ.prod (normalVector ι))

theorem measurable_unitFinePrice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (B p s R Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable (Function.uncurry (unitFinePrice U C A B p s R f σ Q δ W c u t d)) :=
  measurable_product_extension (sup_le_sup (MeasurableSpace.comap_mono (crossingInfo_le 1 t 12)) le_rfl)
    (regional_unitFinePrice hf hσ ha hb hu hA B p s R Q δ W c u d)

theorem measurable_stageSlope (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hq : UnitLikelihood q) (hF : Measurable F) (β : Finset ι)
    (B p s R Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable (stageSlope U C A B p s R q F β f σ Q δ W c u t d) :=
  measurable_slopeError (measurable_unitFinePrice hf hσ ha hb hu hA B p s R Q δ W c u d)
    ((measurable_bridgeMarks U C A s hq hF).comp measurable_fst) β

theorem stageSlope_integrable [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hq : UnitLikelihood q)
    (hF : Measurable F) (hL : 0 ≤ L) (hF' : ∀ w i, |F w i| ≤ L)
    (β : Finset ι) (B p s R W c u : ℝ) (d : CrossingRecord N J) :
    Integrable (stageSlope U C A B p s R q F β f σ Q δ W c u t d) (μ.prod (normalVector ι)) :=
  bounded_slope_integrable (measurable_unitFinePrice hf hσ ha hb hu hA B p s R Q δ W c u d)
    ((measurable_bridgeMarks U C A s hq hF).comp measurable_fst)
    (unitFinePrice_bound hf hσ ha hb U C A B p s R hQ hδ hδ' W c u t d)
    (fun z i => bridgeMarks_bound U C A s hq hF hL hF' z.1 i) β

end FPP3
