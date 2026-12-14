module

public import FPP3.Prism.ArcBound
public import FPP3.Prism.StripEnergy
public import FPP3.Prism.ConeObservation
import Mathlib.Tactic.Linarith

/-!
# Lipschitz estimate for a restricted arrival

The competitors may be restricted to a family satisfying the same
deterministic local length bounds at every density. If the class
of competitors is empty, the restricted price does not vary.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c W t D R : ℝ}
  {C : ι → Pt 2} {v : ι → ℝ} {y : Pt 2}

omit [Fintype ι] in
theorem le_conePrice_on_bounded {ρ : Pt 2 → ℝ} {L x : ℝ}
    (hρ : Continuous ρ) (ha : 0 < a) (hb : ∀ t, a ≤ ρ t ∧ ρ t ≤ b)
    (hex : ∃ γ, ConePath W L y γ)
    (h : ∀ γ, ConePath W L y γ →
      (∀ z, occupiedLength γ (closedBall z 2) ≤ (2 * b * 2 + 1) / a) → x ≤ pathCost ρ γ) :
    x ≤ conePrice W L ρ y := by
  obtain ⟨γ,hγ,hl,he⟩ := conePrice_countable_inf ha ((hb 0).1.trans (hb 0).2) hex
  rw [he ρ hρ hb]
  exact le_ciInf fun j => h _ (hγ j) (fun z => hl j z 2 (by norm_num))

theorem conePrice_shift_upper (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W) (hR : W ≤ R)
    (hv : ∀ i, v i ≠ 0 → Pt.lon y - R ≤ Pt.lon (C i)) (ν : WhiteNoiseConfig (Pt 2)) :
    conePrice W (coneSlope c) (convolutionDensity f σ (noiseShift U ν v)) y -
      conePrice W (coneSlope c) (convolutionDensity f σ ν) y ≤
        √(stripEnergy f a b c D R * (∑ i, v i ^ 2)) := by
  by_cases hex : ∃ γ, ConePath W (coneSlope c) y γ
  · have hl : 0 < coneSlope c := by linarith only [coneSlope_lower hc]
    have hr := zero_lt_one.trans_le (hW.trans hR)
    rw [sub_le_comm]
    refine le_conePrice_on_bounded (hσ.continuous.comp (continuous_noiseField hf ν)) ha
      (fun _ => hb _) hex ?_
    intro γ hγ hlen
    have hh := pathCost_lipschitz_sq hf hσ (fun t => ha.le.trans (hb t).1) hD hU hu
      (fun i => hlen (C i)) (measurableSet_le measurable_const Pt.continuous_lon.measurable)
      (by positivity) (cone_recent_length hγ.2.2 hW hl hR)
      (fun i hi => recent_cell_subset (hv i hi)) ν
    rw [sub_le_comm]
    refine (sub_le_sub (conePrice_le _ hγ) le_rfl).trans ?_
    exact (le_abs_self _).trans ((sqrt_sq_eq_abs _).ge.trans (sqrt_le_sqrt hh))
  rw [conePrice_empty hex _ (convolutionDensity f σ ν),sub_self]
  exact sqrt_nonneg _

theorem conePrice_shift (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W) (hR : W ≤ R)
    (hv : ∀ i, v i ≠ 0 → Pt.lon y - R ≤ Pt.lon (C i)) (ν : WhiteNoiseConfig (Pt 2)) :
    |conePrice W (coneSlope c) (convolutionDensity f σ (noiseShift U ν v)) y -
      conePrice W (coneSlope c) (convolutionDensity f σ ν) y| ≤
        √(stripEnergy f a b c D R * (∑ i, v i ^ 2)) := by
  refine abs_le.mpr ⟨?_,conePrice_shift_upper hf hσ ha hb hU hu hD hc hW hR hv ν⟩
  have hh := conePrice_shift_upper (v := -v) hf hσ ha hb hU hu hD hc hW hR
    (fun i hi => hv i (by simpa only [Pi.neg_apply,neg_ne_zero] using hi)) (noiseShift U ν v)
  rw [noiseShift_add,add_neg_cancel] at hh
  rw [neg_le,neg_sub]
  simpa only [noiseShift,Pi.zero_apply,zero_smul,Finset.sum_const_zero,add_zero,
    Pi.neg_apply,neg_sq] using hh

end FPP3
