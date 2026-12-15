module

public import FPP3.Prism.DriftSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Correlation along a reveal, summed over the observed record alphabet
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
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

noncomputable def profileCorrelation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (z : ℝ) : ℝ :=
  ∑ d, correlationMean μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d) z

noncomputable def profileRate (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (z : ℝ) : ℝ :=
  ∑ d, correlationRate μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d) z

theorem profileCorrelation_regular (μ : Measure (WhiteNoiseConfig (Pt 2)))
    [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : B ≤ A) (hr : W ≤ 4*r) (hB : t-4*r ≤ B) (hA : A ≤ t+10)
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) (u : ℝ) :
    Continuous (profileCorrelation μ Y U C A B p r f σ Q δ W c u t) ∧
      ∀ z ∈ Ioo (0:ℝ) 1, HasDerivAt (profileCorrelation μ Y U C A B p r f σ Q δ W c u t) (profileRate μ Y U C A B p r f σ Q δ W c u t z) z := by
  have hl := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  have hd (d : CrossingRecord N J) :
      Continuous (correlationMean μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d)) ∧
        ∀ z ∈ Ioo (0:ℝ) 1, HasDerivAt (correlationMean μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d)) (correlationRate μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d) z) z := by
    have hq : UnitLikelihood (recordLikelihood μ (crossingInfo 1 t 12) Y d) := recordLikelihood_unit (crossingInfo_le 1 t 12) d
    have hq' : Measurable (Function.uncurry (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d))) :=
      hq.1.comp (measurable_bridgeNoise U C A p)
    have he := measurable_product_extension (crossingInfo_le 1 t 12)
      (regional_profileValue hf hσ.continuous ha hb hu hA B p r Q δ W c u d)
    have hq'' (w x) : |terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d) w x| ≤ 1 := by
      have hh := (terminalLikelihood_unit U C A p hq w).2 x
      rw [abs_of_nonneg hh.1]; exact hh.2
    have hb' := profileValue_bound hf hσ.continuous ha hb U C A B p r hQ hδ hδ' W c u t d
    have hf' := profileValue_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp h hr hB u d
    exact ⟨continuous_correlationMean hq' hq'' he hb' (by positivity) hf',
      fun z hz => correlationMean_hasDerivAt hq' hq'' he hb' (by positivity) hf' hz.1.le hz.2⟩
  have he : profileCorrelation μ Y U C A B p r f σ Q δ W c u t = (∑ d, correlationMean μ (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d)) (profileValue U C A B p r f σ Q δ W c u t d)) := by
    ext z
    simp [profileCorrelation]
  refine ⟨continuous_finsetSum Finset.univ (fun d _ => (hd d).1),fun z hz => ?_⟩
  rw [he]
  exact HasDerivAt.sum (fun d _ => (hd d).2 z hz)

end FPP3
