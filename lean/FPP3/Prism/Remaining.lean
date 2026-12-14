module

public import FPP3.Prism.SplitCost
public import IsotropicVariance.Infra.Curves.Concat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Remaining path length under restriction and concatenation
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Infra.Curves Set

namespace FPP3

variable {E : Type*} [MetricSpace E] {a b t : ℝ}

noncomputable def remainingLength (γ : RectifiableCurve E) (t : ℝ) : ℝ :=
  γ.length.toReal - γ.cumulativeLength t

theorem remaining_zero (γ : RectifiableCurve E) : remainingLength γ 0 = γ.length.toReal := by
  rw [remainingLength, γ.cumulativeLength_of_nonpos le_rfl, sub_zero]

theorem remaining_one (γ : RectifiableCurve E) : remainingLength γ 1 = 0 := by
  rw [remainingLength, γ.cumulativeLength_of_one_le le_rfl, sub_self]

theorem length_subarc (γ : RectifiableCurve E) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    (γ.subcurve a b ha hab hb).length.toReal = γ.cumulativeLength b - γ.cumulativeLength a := by
  rw [γ.length_subcurve, γ.arcLengthMeasure_Icc,
    ENNReal.toReal_ofReal (sub_nonneg.mpr (γ.monotone_cumulativeLength hab))]

theorem remaining_subarc (γ : RectifiableCurve E) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1)
    (ht : t ∈ Icc (0 : ℝ) 1) :
    remainingLength (γ.subcurve a b ha hab hb) t =
      γ.cumulativeLength b - γ.cumulativeLength (subParam a b t) := by
  rw [remainingLength, length_subarc, γ.cumulativeLength_subcurve ha hab hb ht]
  ring

theorem concat_length_left (γ δ : RectifiableCurve E) (h : γ.toFun 1 = δ.toFun 0)
    (ht : t ∈ Icc (0 : ℝ) (1 / 2)) :
    (γ.concat δ h).cumulativeLength t = γ.cumulativeLength (2 * t) := by
  have ht' : 2 * t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hh := congrFun (RectifiableCurve.cumulativeLength_congr
    (γ.concat_subcurve_left δ h)) (2 * t)
  rw [RectifiableCurve.cumulativeLength_subcurve _ _ _ _ ht',
    RectifiableCurve.cumulativeLength_of_nonpos _ le_rfl, sub_zero,
    show subParam 0 (1 / 2) (2 * t) = t by unfold subParam; ring] at hh
  exact hh

theorem concat_length_mid (γ δ : RectifiableCurve E) (h : γ.toFun 1 = δ.toFun 0) :
    (γ.concat δ h).cumulativeLength (1 / 2) = γ.length.toReal := by
  rw [concat_length_left γ δ h (by norm_num), γ.cumulativeLength_of_one_le (by norm_num)]

theorem concat_length_right (γ δ : RectifiableCurve E) (h : γ.toFun 1 = δ.toFun 0)
    (ht : t ∈ Icc (1 / 2 : ℝ) 1) :
    (γ.concat δ h).cumulativeLength t = γ.length.toReal + δ.cumulativeLength (2 * t - 1) := by
  have ht' : 2 * t - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hh := congrFun (RectifiableCurve.cumulativeLength_congr
    (γ.concat_subcurve_right δ h)) (2 * t - 1)
  rw [RectifiableCurve.cumulativeLength_subcurve _ _ _ _ ht', concat_length_mid,
    show subParam (1 / 2) 1 (2 * t - 1) = t by unfold subParam; ring] at hh
  exact (sub_eq_iff_eq_add'.mp hh)

theorem concat_length (γ δ : RectifiableCurve E) (h : γ.toFun 1 = δ.toFun 0) :
    (γ.concat δ h).length.toReal = γ.length.toReal + δ.length.toReal := by
  have hh := concat_length_right γ δ h (t := 1) (by norm_num)
  rw [RectifiableCurve.cumulativeLength_of_one_le _ le_rfl,
    δ.cumulativeLength_of_one_le (by norm_num)] at hh
  exact hh

theorem concat_cost {m : ℕ} {ρ : Pt m → ℝ} (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (γ δ : RectifiableCurve (Pt m)) (h : γ.toFun 1 = δ.toFun 0) :
    pathCost ρ (γ.concat δ h) = pathCost ρ γ + pathCost ρ δ := by
  unfold pathCost
  rw [γ.cost_concat δ h hm.ennreal_ofReal,
    ENNReal.toReal_add (pathCost_finite hb _) (pathCost_finite hb _)]

end FPP3
