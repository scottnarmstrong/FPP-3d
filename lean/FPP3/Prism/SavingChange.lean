module

public import FPP3.Prism.SavingShift
public import FPP3.Prism.ChangeExpectations
public import FPP3.Prism.SavingEvent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A saving forces large price changes or a large regret

The two changes share their first price exactly. The redrawn
experiment only modifies the second one.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}
variable {S : Finset ι} {d e : ℝ} {D₀ D₁ : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

theorem integrable_selectedCut (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p : ℝ) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t cut : ℝ)
    (hd : ∀ i, MeasurableSet {w | D₁ w = i}) :
    Integrable (selectedCut U C p cut f σ Q δ W c u t D₁) (μ.prod (normalVector ι)) := by
  have hm := measurable_selectedCut hf hσ ha hb U C p cut Q δ W c u t hd
  refine Integrable.of_bound hm.aestronglyMeasurable (|-Q * log 4| + |-Q * log δ|)
    (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs,selectedCut]
  obtain ⟨hl,hu⟩ := cutPrediction_bounds hf hσ ha hb U C p cut hQ hδ hδ' W c u t (D₁ z.1) z
  exact abs_le.mpr ⟨by linarith [neg_le_abs (-Q * log 4),abs_nonneg (-Q * log δ)],
    by linarith [le_abs_self (-Q * log δ),abs_nonneg (-Q * log 4)]⟩

theorem integrable_selectedRedraw (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p : ℝ) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t cut : ℝ) (S : Finset ι)
    (hd : ∀ i, MeasurableSet {w | D₁ w = i}) :
    Integrable (fun z : Drawing ι =>
      redrawPrediction U C S p cut f σ Q δ W c u t (D₁ z.1.1) z) (drawLaw μ ι) := by
  have hm := measurable_selected (D := fun z : Drawing ι => D₁ z.1.1)
    (fun d => (hd d).preimage measurable_fst.fst)
    (measurable_redrawPrediction hf hσ ha hb U C S p cut Q δ W c u t)
  refine Integrable.of_bound hm.aestronglyMeasurable (|-Q * log 4| + |-Q * log δ|)
    (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs,redrawPrediction]
  obtain ⟨hl,hu⟩ := cutPrediction_bounds hf hσ ha hb U C p cut hQ hδ hδ' W c u t (D₁ z.1.1)
    (stripSample U S p z,z.1.2)
  exact abs_le.mpr ⟨by linarith [neg_le_abs (-Q * log 4),abs_nonneg (-Q * log δ)],
    by linarith [le_abs_self (-Q * log δ),abs_nonneg (-Q * log 4)]⟩

theorem saving_change_bound (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p : ℝ) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u d e B : ℝ) (S : Finset ι)
    (hd : ∀ i, MeasurableSet {w | D₀ w = i}) (he : ∀ i, MeasurableSet {w | D₁ w = i})
    (hv : 0 < v) (g : ℝ) :
    (drawLaw μ ι).real (savingEvent U C S p d e f σ Q δ W c u D₀ D₁ (g*v)) * g ≤
      actualChangeMean μ abs U C p B d v f σ Q δ W c u e D₁ +
      redrawnChangeMean S μ abs U C p B d v f σ Q δ W c u e D₁ +
      ∫ z, |(selectedCut U C p (d+10) f σ Q δ W c u d D₀ z -
        selectedCut U C p d f σ Q δ W c u e D₁ z) / v| ∂μ.prod (normalVector ι) := by
  have hi (x y : ℝ) {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
      (hR : ∀ i, MeasurableSet {w | R w = i}) :=
    integrable_selectedCut μ hf hσ ha hb U C p hQ hδ hδ' W c u x y hR
  have h₀ := hi d (d+10) hd
  have h₁ := hi e d he
  have h₂ := hi e B he
  have h₃ := integrable_selectedRedraw μ hf hσ ha hb U C p hQ hδ hδ' W c u e d S he
  have hm := measurable_savingEvent hf hσ ha hb U C p S d e Q δ W c u hd he (g*v)
  refine saving_product_bound ((h₁.sub h₂).div_const v)
    ((h₃.sub (h₂.comp_fst _)).div_const v) ((h₀.sub h₁).div_const v) hm ?_
  intro z hz
  change redrawPrediction U C S p d f σ Q δ W c u e (D₁ z.1.1) z ≤
    selectedCut U C p (d+10) f σ Q δ W c u d D₀ z.1 - g*v at hz
  simp only [Pi.sub_apply]
  field_simp
  linarith only [hz]

end FPP3
