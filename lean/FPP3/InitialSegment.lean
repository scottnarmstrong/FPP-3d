module

public import IsotropicVariance.Infra.TimeConstant.Bounds
public import IsotropicVariance.Statements.Curves.PassageTime

/-!
# A change of length density near the starting point

The cost comparison holds for every rectifiable competitor. No choice or
regularity of geodesics is used.
-/

public section

open MeasureTheory IsotropicVariance Set
open scoped ENNReal

namespace FPP3

/-- An initial segment of the desired arclength stays in the corresponding closed ball. -/
theorem exists_initial_segment {E : Type*} [MetricSpace E] (γ : RectifiableCurve E)
    {r : ℝ} (hr : 0 ≤ r) (hd : r ≤ dist (γ.toFun 0) (γ.toFun 1)) :
    ∃ t ∈ Icc (0 : ℝ) 1, γ.arcLengthMeasure (Icc 0 t) = ENNReal.ofReal r ∧
      ∀ s ∈ Icc (0 : ℝ) t, γ.toFun s ∈ Metric.closedBall (γ.toFun 0) r := by
  have hh := ENNReal.toReal_mono γ.length_ne_top γ.edist_endpoints_le_length
  rw [edist_dist, ENNReal.toReal_ofReal dist_nonneg] at hh
  have hm : r ∈ Icc (γ.cumulativeLength 0) (γ.cumulativeLength 1) := by
    rw [γ.cumulativeLength_of_nonpos le_rfl, γ.cumulativeLength_of_one_le le_rfl]
    exact ⟨hr, hd.trans hh⟩
  obtain ⟨t, ht, htr⟩ := intermediate_value_Icc zero_le_one
    γ.continuous_cumulativeLength.continuousOn hm
  have he : γ.arcLengthMeasure (Icc 0 t) = ENNReal.ofReal r := by
    rw [γ.arcLengthMeasure_Icc, γ.cumulativeLength_of_nonpos le_rfl, sub_zero, htr]
  refine ⟨t, ht, he, ?_⟩
  intro s hs
  have hs' := hs.2.trans ht.2
  have hb := (γ.subcurve 0 s le_rfl hs.1 hs').edist_endpoints_le_length
  rw [γ.subcurve_start, γ.subcurve_end, γ.length_subcurve] at hb
  have hm' := measure_mono (μ := γ.arcLengthMeasure) (Icc_subset_Icc (le_refl 0) hs.2)
  rw [he] at hm'
  have hc := ENNReal.toReal_mono ENNReal.ofReal_ne_top (hb.trans hm')
  rw [edist_dist, ENNReal.toReal_ofReal dist_nonneg, ENNReal.toReal_ofReal hr, dist_comm] at hc
  exact hc

/-- A monotone change of size at least `δ` within distance `r` adds at least
`δ * r` to the extended cost of a path that goes this far. -/
theorem initial_cost_gain {E : Type*} [MetricSpace E] (γ : RectifiableCurve E)
    {r δ : ℝ} (hr : 0 ≤ r) (hδ : 0 ≤ δ) (hd : r ≤ dist (γ.toFun 0) (γ.toFun 1))
    {ρ σ : E → ℝ} (hρ : ∀ x, 0 ≤ ρ x) (h : ∀ x, ρ x ≤ σ x)
    (hball : ∀ x ∈ Metric.closedBall (γ.toFun 0) r, δ + ρ x ≤ σ x) :
    ENNReal.ofReal (δ * r) + γ.cost (fun x => ENNReal.ofReal (ρ x)) ≤
      γ.cost (fun x => ENNReal.ofReal (σ x)) := by
  obtain ⟨t, _, he, hseg⟩ := exists_initial_segment γ hr hd
  let f : ℝ → ℝ≥0∞ := (Icc 0 t).indicator (fun _ => ENNReal.ofReal δ)
  have hf : Measurable f := measurable_const.indicator measurableSet_Icc
  have hmass : ENNReal.ofReal (δ * r) = ∫⁻ s, f s ∂γ.arcLengthMeasure := by
    dsimp [f]
    rw [lintegral_indicator measurableSet_Icc, setLIntegral_const, he, ENNReal.ofReal_mul hδ]
  rw [hmass, RectifiableCurve.cost, ← lintegral_add_left hf]
  apply lintegral_mono
  intro s
  change f s + ENNReal.ofReal (ρ (γ.toFun s)) ≤ ENNReal.ofReal (σ (γ.toFun s))
  by_cases hs : s ∈ Icc 0 t
  · rw [show f s = ENNReal.ofReal δ from indicator_of_mem hs _, ← ENNReal.ofReal_add hδ (hρ _)]
    exact ENNReal.ofReal_le_ofReal (hball _ (hseg s hs))
  · rw [show f s = 0 from indicator_of_notMem hs _, zero_add]
    exact ENNReal.ofReal_le_ofReal (h _)

/-- The same lower bound passes to the infimum over curves. -/
theorem passageTime_initial_gain {m : ℕ} {u v : Pt m} {r δ M : ℝ} (hr : 0 ≤ r)
    (hδ : 0 ≤ δ) (hd : r ≤ dist u v) {ρ σ : Pt m → ℝ}
    (hρ : ∀ x, 0 ≤ ρ x) (hσ : ∀ x, σ x ≤ M) (h : ∀ x, ρ x ≤ σ x)
    (hball : ∀ x ∈ Metric.closedBall u r, δ + ρ x ≤ σ x) :
    δ * r + passageTime ρ u v ≤ passageTime σ u v := by
  let p := fun x => ENNReal.ofReal (ρ x)
  let q := fun x => ENNReal.ofReal (σ x)
  have hfin {f : Pt m → ℝ≥0∞} (hf : ∀ x, f x ≤ ENNReal.ofReal M) :
      Infra.Measurability.passageTime f u v ≠ ⊤ :=
    ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (edist_ne_top _ _))
      (Infra.Measurability.passageTime_le_edist hf u v)
  have hp := hfin (f := p) (fun x => ENNReal.ofReal_le_ofReal ((h x).trans (hσ x)))
  have hq := hfin (f := q) (fun x => ENNReal.ofReal_le_ofReal (hσ x))
  have hg : ENNReal.ofReal (δ * r) + Infra.Measurability.passageTime p u v ≤
      Infra.Measurability.passageTime q u v := by
    refine le_iInf fun γ => le_iInf fun h0 => le_iInf fun h1 => ?_
    have hd' : r ≤ dist (γ.toFun 0) (γ.toFun 1) := by rw [h0, h1]; exact hd
    refine (add_le_add le_rfl (Infra.Measurability.passageTime_le_cost p γ h0 h1)).trans ?_
    exact initial_cost_gain γ hr hδ hd' hρ h (by rw [h0]; exact hball)
  have H := ENNReal.toReal_mono hq hg
  rw [ENNReal.toReal_add ENNReal.ofReal_ne_top hp,
    ENNReal.toReal_ofReal (mul_nonneg hδ hr)] at H
  exact H

/-- Strict comparison at the start gives one gain for all endpoints at distance ≥ 1. -/
theorem exists_passageTime_gain {m : ℕ} {u : Pt m} {M : ℝ} {ρ σ : Pt m → ℝ}
    (hcρ : Continuous ρ) (hcσ : Continuous σ) (hρ : ∀ x, 0 ≤ ρ x) (hσ : ∀ x, σ x ≤ M)
    (h : ∀ x, ρ x ≤ σ x) (h0 : ρ u < σ u) :
    ∃ c : ℝ, 0 < c ∧ ∀ v, 1 ≤ dist u v → c + passageTime ρ u v ≤ passageTime σ u v := by
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (sub_pos.mpr h0)
  have hnb := (hcσ.sub hcρ).continuousAt.preimage_mem_nhds (Ioi_mem_nhds hδ')
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hnb
  let s := min 1 (r / 2)
  have hs : 0 < s := lt_min zero_lt_one (half_pos hr)
  refine ⟨δ * s, mul_pos hδ hs, fun v hv =>
    passageTime_initial_gain hs.le hδ.le ((min_le_left _ _).trans hv) hρ hσ h ?_⟩
  intro x hx
  have hx' : dist x u < r := (Metric.mem_closedBall.mp hx).trans_lt
    ((min_le_right _ _).trans_lt (half_lt_self hr))
  exact le_sub_iff_add_le.mp (le_of_lt (show δ < σ x - ρ x from hball hx'))

end FPP3
