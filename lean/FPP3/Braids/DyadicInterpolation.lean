module

public import FPP3.Braids.GeodesicRadius
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform correction estimates on all intervals with dyadic endpoints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {w : RationalTrajectory} {g : BudgetPath} {u : ℚ}

noncomputable def enlargedBudget (α C v : ℝ) (m n : ℕ) : ℝ :=
  (1 + 16000*(1 + 2 * dyadicSeries α * C)) * dyadicBudget α C v m n

theorem dyadicBudget_enlarge (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v) (m n : ℕ) :
    dyadicBudget α C v m n ≤ enlargedBudget α C v m n := by
  have he := (zero_le_one.trans (dyadicSeries_one hα))
  exact le_mul_of_one_le_left (dyadicBudget_nonneg hα hC hv _ _)
    (le_add_of_nonneg_right (by positivity))

theorem dyadicBudget_absorb (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v) {r : ℕ}
    (h : (r:ℝ)^2 ≤ 40 + 48 * dyadicBudget α C v (m+r) n) :
    dyadicBudget α C v (m+r) n ≤ enlargedBudget α C v m n := by
  let V := v + 16 + 16 * ((m:ℝ)+(n:ℝ))
  let A := 2 * dyadicSeries α * C * (dyadicSize n)^α
  have hV : 1 ≤ V := by unfold V; linarith [Nat.cast_nonneg (α := ℝ) m,Nat.cast_nonneg (α := ℝ) n]
  have hS := zero_le_one.trans (dyadicSeries_one hα)
  have he := dyadicSize_pos n
  have hA : 0 ≤ A := by unfold A; positivity
  have hA' : A ≤ 2 * dyadicSeries α * C :=
    mul_le_of_le_one_right (by positivity)
      (Real.rpow_le_one he.le (dyadicSize_le n) hα.le)
  have h₁ : dyadicBudget α C v m n = A * V := by
    unfold A V dyadicBudget dyadicWeight
    ring
  have h₂ : dyadicBudget α C v (m+r) n = A * (V + 16*r) := by
    unfold A V dyadicBudget dyadicWeight
    rw [Nat.cast_add]
    ring
  rw [h₂,← mul_assoc] at h
  have hh := excursion_rank r V A (Nat.cast_nonneg _) hV hA h
  have ha := mul_le_mul_of_nonneg_right hA' (zero_le_one.trans hV)
  have hb : V + 16 * r ≤ (1 + 16000*(1 + 2 * dyadicSeries α * C)) * V := by
    linarith only [hh,ha]
  rw [enlargedBudget,h₂,h₁]
  exact (mul_le_mul_of_nonneg_left hb hA).trans_eq (by ring)

theorem dyadic_lower (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hX : RationalComposes X) (hD : DyadicControl X o α C v)
    (hI : DyadicInterval o a b n N j k) (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) :
    kinetic ((b:ℝ)-(a:ℝ)) x y ≤ X (rationalStep a b hI.lt) (x,y) +
      enlargedBudget α C v m n := by
  obtain ⟨g,ga,gb,hg⟩ := rational_geodesic hX a b hI.lt x y
  obtain ⟨r,hr,hq⟩ := small_geodesic_radius hα hC hv hX hD hI hx hy hg ga gb
  have he := dyadic_total_lower hα hC hv hD hg hr hI
  rw [kineticLink,ga,gb] at he
  simp only [sub_zero] at he
  exact he.trans (add_le_add le_rfl (dyadicBudget_absorb hα hC hv hq))

theorem dyadic_interpolation (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hX : RationalComposes X) (hD : DyadicControl X o α C v)
    (hI : DyadicInterval o a b n N j k) (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) :
    |rationalCorrection (rationalStep a b hI.lt) X (x,y)| ≤ enlargedBudget α C v m n := by
  have h₁ := dyadic_lower hα hC hv hX hD hI hx hy
  have h₂ := (dyadic_upper hα hC hv hD hX hI hx hy).trans
    (dyadicBudget_enlarge hα hC hv m n)
  change |X (rationalStep a b hI.lt) (x,y) - kinetic ((b:ℝ)-(a:ℝ)) x y| ≤ _
  exact abs_le.mpr ⟨by linarith only [h₁],h₂⟩

def DyadicInterpolation (X : RationalField) (o : ℚ) (α C v : ℝ) : Prop :=
  ∀ (m n N j k : ℕ) (a b : ℚ) (hI : DyadicInterval o a b n N j k)
    (x y : BraidSpace), ‖x‖ ≤ (2:ℝ)^m → ‖y‖ ≤ (2:ℝ)^m →
      |rationalCorrection (rationalStep a b hI.lt) X (x,y)| ≤ enlargedBudget α C v m n

theorem dyadic_interpolation_tail (h : StepTail ν α γ C)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hα : 0 < α) (hγ : γ ≤ 1) (hC : 0 ≤ C) (o : ℚ) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real {X | ¬ DyadicInterpolation X o α C v} ≤
      5000 * exp (-v) := by
  have he : {X | ¬ DyadicInterpolation X o α C v} ≤ᵐ[(ν : Measure RationalField)]
      {X | ¬ DyadicControl X o α C v} := by
    filter_upwards [hcomp] with X hX
    intro hn hd
    exact hn fun _ _ _ _ _ _ _ hI _ _ hx hy =>
      dyadic_interpolation hα hC hv hX hd hI hx hy
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae he)).trans
    (dyadic_control_tail h hγ o hv)

end FPP3
