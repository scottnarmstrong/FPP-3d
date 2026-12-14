module

public import FPP3.Prism.Lag
public import IsotropicVariance.Paper.Proofs.SlabComparison.ExistsNearOptimal
import Mathlib.Tactic.Linarith

/-!
# Reversing the given near minimizer

Use the Lipschitz representative at uniform speed. Ordered visits to the
original curve correspond to reverse-ordered visits to the new one, even
when some intervals carry zero length.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper
open IsotropicVariance.Infra.Curves IsotropicVariance.Paper.Proofs Set
open scoped ENNReal NNReal

namespace FPP3

variable {m : ℕ}

theorem reverse_path (γ : RectifiableCurve (Pt m)) :
    ∃ (δ : RectifiableCurve (Pt m)) (τ : ℝ → ℝ),
      δ.toFun 0 = γ.toFun 1 ∧ δ.toFun 1 = γ.toFun 0 ∧
      Antitone τ ∧ MapsTo τ (Icc 0 1) (Icc 0 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, δ.toFun (τ t) = γ.toFun t) ∧
      (∀ ρ : Pt m → ℝ, Measurable ρ → pathCost ρ δ = pathCost ρ γ) := by
  let g : LipCurve (Pt m) (γ.toFun 0) (γ.toFun 1) :=
    ⟨γ.constantSpeed.toFun, ⟨_, γ.lipschitzOnWith_constantSpeed⟩,
      γ.constantSpeed_start, γ.constantSpeed_end⟩
  let δ := g.reverse.toRectifiable
  let τ := fun t => 1 - γ.cumulativeLength t / γ.length.toReal
  have hn := ENNReal.toReal_nonneg (a := γ.length)
  refine ⟨δ, τ, g.reverse.map_zero, g.reverse.map_one, ?_, ?_, ?_, ?_⟩
  · intro s t hst
    exact sub_le_sub_left (div_le_div_of_nonneg_right (γ.monotone_cumulativeLength hst) hn) _
  · intro t _
    obtain ⟨hl, hu⟩ := arc_length_range γ t
    exact ⟨sub_nonneg.mpr (div_le_one_of_le₀ hu hn), sub_le_self _ (div_nonneg hl hn)⟩
  · intro t ht
    change γ.natural ((1 - (1 - γ.cumulativeLength t / γ.length.toReal)) *
      γ.length.toReal) = γ.toFun t
    rw [sub_sub_cancel]
    have he : γ.cumulativeLength t / γ.length.toReal * γ.length.toReal =
        γ.cumulativeLength t := by
      by_cases h : γ.length.toReal = 0
      · obtain ⟨hl, hu⟩ := arc_length_range γ t
        rw [h, mul_zero]
        exact le_antisymm hl (hu.trans_eq h)
      exact div_mul_cancel₀ _ h
    rw [he, γ.natural_cumulativeLength ht]
  intro ρ hρ
  have hρ' : Measurable fun x => Real.toNNReal (ρ x) := measurable_real_toNNReal.comp hρ
  have hcost : g.reverse.toRectifiable.cost (fun x => ENNReal.ofReal (ρ x)) =
      g.toRectifiable.cost (fun x => ENNReal.ofReal (ρ x)) := by
    change g.reverse.toRectifiable.cost (fun x => (Real.toNNReal (ρ x) : ℝ≥0∞)) =
      g.toRectifiable.cost (fun x => (Real.toNNReal (ρ x) : ℝ≥0∞))
    rw [g.reverse.toRectifiable_cost hρ', g.toRectifiable_cost hρ', g.cost_reverse]
  exact congrArg ENNReal.toReal (hcost.trans (γ.cost_constantSpeed hρ.ennreal_ofReal))

theorem reverse_oneOptimal (X : Setting m) (ω : X.Ω) {u v : Pt m}
    {γ : RectifiableCurve (Pt m)} (hγ : IsOneOptimal (X.ρ ω) univ u v γ) :
    ∃ (δ : RectifiableCurve (Pt m)) (τ : ℝ → ℝ),
      IsOneOptimal (X.ρ ω) univ v u δ ∧
      Antitone τ ∧ MapsTo τ (Icc 0 1) (Icc 0 1) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, δ.toFun (τ t) = γ.toFun t := by
  obtain ⟨δ, τ, h0, h1, hm, ht, he, hc⟩ := reverse_path γ
  refine ⟨δ, τ, ⟨h0.trans hγ.2.1, h1.trans hγ.1, fun _ _ => mem_univ _, ?_⟩, hm, ht, he⟩
  have hu (x y : Pt m) : restrictedPassageTime (X.ρ ω) univ x y = X.passTime ω x y := by
    simp [restrictedPassageTime, Setting.passTime, IsotropicVariance.passageTime]
  have hcost := hc (X.ρ ω) (X.measurable_ρ.comp measurable_prodMk_left)
  unfold pathCost at hcost
  rw [ENNReal.toReal_eq_toReal_iff' (Classical.setting_curve_cost_ne_top X ω δ)
    (Classical.setting_curve_cost_ne_top X ω γ)] at hcost
  rw [hcost, hu, Profiles.passTime_comm (X := X) ω v u, ← hu]
  exact hγ.2.2.2

end FPP3
