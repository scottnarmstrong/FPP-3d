module

public import FPP3.Prism.PlaneCap
import Mathlib.Tactic.Linarith

/-!
# Likely records on one plane

A transverse radius and a passage-time deviation determine the typical
alphabet. The exceptional mass separates into the direction error, the
two passage-time tails, the positional collision loss and the transverse
tail on the direction event.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

noncomputable def positionCount (u H : ℝ) : ℕ := (2 * ⌈2 * (H + u) / u⌉₊ + 1) ^ 2

noncomputable def priceCount (b W c u ε D : ℝ) : ℕ :=
  ⌈(2 * D + priceSlack b W c u ε + 1) / u⌉₊ + 1

noncomputable def displacement (γ : RectifiableCurve (Pt 2)) (t : ℝ) : ℝ :=
  ‖Pt.tr (crossingPoint Pt.lon γ t)‖

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {M : ℕ} {y : Pt 2}
  {a b W c u δ ε t v p D α : ℝ} {Γ : ℕ → RectifiableCurve (Pt 2)}
  {s : WhiteNoiseConfig (Pt 2) → ℕ} {A : Set (WhiteNoiseConfig (Pt 2))}

theorem likely_crossing_record (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c)
    (hu : 0 < u) (hε : 0 ≤ ε) (hM : (b * ‖y‖ + ε) / a ≤ u * M)
    (hm : Measurable s) (hxy : ∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y)
    (ht : 2 ≤ t) (ht' : t + 2 ≤ Pt.lon y) (hv : 0 ≤ v)
    (hnear : ∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)))
    (hA : MeasurableSet A) (hal : ∀ ν ∈ A, Aligned (Γ (s ν)) W c δ)
    (hp : 0 ≤ p) (hα : 0 < α) (hD : 0 < D)
    (hvar : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ ≤ p ^ 2 * D ^ 2)
    (H : ℝ) (N : ℕ) :
    ∃ (E : Set (WhiteNoiseConfig (Pt 2))) (R : Finset (CrossingRecord M N)),
      MeasurableSet E ∧ E ⊆ A ∧
      R.card ≤ positionCount u H * priceCount b W c u ε D ∧
      (∀ ν ∈ E, recordCode M N u t (convolutionDensity f σ ν) (Γ (s ν)) ∈ R) ∧
      cappedPosition μ (fun ν => crossingCode M u t (Γ (s ν))) E t v α ∧
      μ.real Eᶜ ≤ μ.real Aᶜ + p ^ 2 +
        positionEnergy μ (fun ν => crossingCode M u t (Γ (s ν))) t v / α +
        (μ.real {ν ∈ A | H < displacement (Γ (s ν)) t} + positionCount u H * (2 * (α * p))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let T := fun ν => passageTime (convolutionDensity f σ ν) 0 y
  have hT : MemLp T 2 μ := passage_memLp hμ hs hσ
    (fun z => ⟨ha.le.trans (hb z).1, (hb z).2⟩) 0 y 2
  have hl (ν) : (Γ (s ν)).length.toReal ≤ u * M := by
    have hh := near_path_length
      (show Measurable (convolutionDensity f σ ν) from
        (hσ.comp (Infra.Example.continuous_convolution f hs ν)).measurable)
      ha (fun _ => hb _) hε (hnear ν)
    rw [(hxy _).1, (hxy _).2, dist_zero_left] at hh
    exact hh.trans hM
  have hY := crossingCode_measurable hm Γ M u t
  obtain ⟨F, hF, hFA, hT', hcap, hprob⟩ :=
    crossing_cutoff hA hY (configuration_passage_measurable hs hσ ha hb 0 y) hT hD hα hvar t v
  obtain ⟨S, hS, hmem⟩ := exists_inner_grid M hu H
  have hbound : μ.real {ν ∈ F | crossingCode M u t (Γ (s ν)) ∉ S} ≤
      μ.real {ν ∈ A | H < displacement (Γ (s ν)) t} := by
    refine measureReal_mono (fun ν hν => ⟨hFA hν.1, lt_of_not_ge ?_⟩)
    exact fun h => hν.2 (hmem _ (crossing_point_bound (hxy (s ν)).1 (hxy _).2
      ⟨by linarith, by linarith⟩ (hl ν)) h)
  obtain ⟨R, hR, hpr⟩ := arrival_list hμ hs hσ (fun z => (hb z).2)
    (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc hu hε hm hxy ht ht' hF
    (fun ν hν => ⟨hnear ν, hal ν (hFA hν), hl ν, hT' ν hν⟩) hp hα.le
    (variance_window hT hD hvar).1 (cappedPosition_mono hv hF hF (Subset.refl _) hY hcap) S N
  obtain ⟨E, hE, hEF, hd, he⟩ := retain_list (P := μ) hF
    (recordCode_measurable hs hσ ha hb hm Γ M N u t) R
  refine ⟨E, R, hE, hEF.trans hFA, hR.trans (Nat.mul_le_mul_right _ hS), hd,
    cappedPosition_mono le_rfl hE hF hEF hY hcap, ?_⟩
  have hsize : (S.card : ℝ) ≤ positionCount u H := Nat.cast_le.mpr hS
  exact he.trans (add_le_add hprob (hpr.trans (add_le_add hbound
    (mul_le_mul_of_nonneg_right hsize (by positivity)))))

end FPP3
