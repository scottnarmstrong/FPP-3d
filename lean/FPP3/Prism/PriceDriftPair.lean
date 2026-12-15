module

public import FPP3.Prism.CorrelationCoordinates
public import FPP3.Prism.QuarticProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The coordinate formula for a cone correlation derivative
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

noncomputable def priceDriftPair (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (i : ι) : ℝ :=
  ∫ z, bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i * normalFirst (finePrice U C A B p s f σ Q δ W c u t d z) i ∂μ.prod (normalVector ι)

theorem quartic_coordinate (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hq : UnitLikelihood q) (Q δ : ℝ)
    (B r W c u : ℝ) (d : CrossingRecord N J) (i : ι) :
    (∫ z, normalFirst (normalSlice (1-τ^4) (terminalLikelihood U C A p q z.1) z.2) i *
        normalFirst (normalSlice (1-τ^4) (profileValue U C A B p r f σ Q δ W c u t d z.1) z.2) i ∂μ.prod (normalVector ι)) =
      (√(τ^4*p)/√(p*r)) * priceDriftPair μ U C A B p (τ^4*p) q f σ Q δ W c u t d i := by
  have hq' : Measurable (Function.uncurry (terminalLikelihood U C A p q)) :=
    hq.1.comp (measurable_bridgeNoise U C A p)
  have he := measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u d)
  have hh := preserving_integral_real (quartic_observation_preserving hμ hU C A hp hp' hτ)
    (measurable_correlationCoordinate hq' he (1-τ^4) i)
  rw [← hh,priceDriftPair,← integral_const_mul]
  exact integral_congr_ae (ae_of_all _ fun z =>
    quartic_first_pair hU C A B hp hp' hτ hq r f σ Q δ W c u t d z i)

theorem quartic_price_rate (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hq : UnitLikelihood q) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (B r W c u : ℝ) (d : CrossingRecord N J) :
    correlationRate μ (terminalLikelihood U C A p q) (profileValue U C A B p r f σ Q δ W c u t d) (1-τ^4) =
      (√(τ^4*p)/√(p*r)) * (∑ i, priceDriftPair μ U C A B p (τ^4*p) q f σ Q δ W c u t d i) / τ^4 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hq' : Measurable (Function.uncurry (terminalLikelihood U C A p q)) :=
    hq.1.comp (measurable_bridgeNoise U C A p)
  have he := measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u d)
  have hq'' (w x) : |terminalLikelihood U C A p q w x| ≤ 1 := by
    have hh := (terminalLikelihood_unit U C A p hq w).2 x
    rw [abs_of_nonneg hh.1]; exact hh.2
  have hr := profileValue_bound hf hσ ha hb U C A B p r hQ hδ hδ' W c u t d
  rw [correlationRate_coordinates hq' hq'' he hr,sub_sub_cancel,Finset.mul_sum]
  exact congrArg (fun x => x/τ^4) (Finset.sum_congr rfl fun i _ =>
    quartic_coordinate hμ hf hσ ha hb hu hA hU hp hp' hτ hq Q δ B r W c u d i)

end FPP3
