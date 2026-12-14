module

public import FPP3.Prism.SelectedRow
public import FPP3.Prism.ReferenceMoments

/-!
# Locality of the reference prediction

At a fixed plane the prediction at every cutoff is a function
of the normalized observation in the past half-space and the
terminal innovations. The extra twelve units cover both the
cutoff and the support of a coordinate.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

theorem regional_noiseShift {Ω : Type*} [mΩ : MeasurableSpace Ω] {S : Set (Pt 2)}
    {w : Ω → WhiteNoiseConfig (Pt 2)} {v : Ω → ι → ℝ}
    (hw : Measurable[mΩ,regionInfo S] w) (hv : Measurable v)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) :
    Measurable[mΩ,regionInfo S] fun x => noiseShift U (w x) (v x) := by
  apply regional_of_evaluations
  intro φ hφ
  simp_rw [noiseShift_apply]
  exact ((regionInfo_eval hφ).comp hw).add
    (Finset.measurable_sum _ fun i _ => ((measurable_pi_apply i).comp hv).mul_const _)

theorem regional_priceProfile (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (r : ι → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[crossingInfo 1 t 12] (priceProfile U r f σ Q δ W c u t d) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  have hh : Measurable (fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) =>
      noiseShift U z.1 (r*z.2)) :=
    regional_noiseShift measurable_fst (measurable_const.mul measurable_snd) U
  have hm : Measurable (Function.uncurry (profileResidual U r f σ W c u t d)) :=
    (coneResidual_observed hf hσ ha hb W c u t d).comp hh
  exact measurable_const.mul (measurable_freshMean (normalVector ι) hm Q δ).log

theorem regional_referencePrice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ) (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (referencePrice U C p A B f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  have hh : Measurable (Function.uncurry (revealNoise U C p A B)) :=
    regional_noiseShift measurable_fst (measurable_const.mul measurable_snd) U
  exact (regional_priceProfile hf hσ ha hb U (cutRight C p B) Q δ W c u t d).comp hh

theorem regional_referenceChange (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E S : ℝ) (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (referenceChange U C p A B E S f σ Q δ W c u t d)) :=
  ((regional_referencePrice hf hσ ha hb U C p A E Q δ W c u t d).sub
    (regional_referencePrice hf hσ ha hb U C p A B Q δ W c u t d)).div_const _

theorem regional_observedCenter (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10) (p : ℝ) :
    Measurable[crossingInfo 1 t 12,crossingInfo 1 t 12] (observedCenter U C p A) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact regional_noiseObservation (cut_observed hu hA p) measurable_id measurable_const

end FPP3
