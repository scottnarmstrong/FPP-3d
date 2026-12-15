module

public import FPP3.Braids.DyadicUpper
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Control of the path excursion through worst-scale errors
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {w : RationalTrajectory} {g : BudgetPath} {u : ℚ}

theorem dyadic_subinterval_cost (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hg : RationalGeodesic X g a b)
    (hR : GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^m)) (hI : DyadicInterval o a b n N j k)
    {p q : ℕ} (hp : j ≤ p) (hpq : p ≤ q) (hq : q ≤ k) :
    kineticLink (fun t => (g t).1) (dyadicTime o N p) (dyadicTime o N q) ≤
      (g (dyadicTime o N q)).2 - (g (dyadicTime o N p)).2 + dyadicBudget α C v m n := by
  obtain ⟨hn,_,hk,rfl,rfl,hδ⟩ := hI
  have hm := (dyadicTime_strict o N).monotone
  have he := dyadic_geodesic_lower hα hC hv hD hg hR hn hpq (hq.trans hk)
    (hm hp) (hm hq) ((sub_le_sub (by exact_mod_cast hm hq) (by exact_mod_cast hm hp)).trans hδ)
  rw [geodesic_cost hg (hm hp) (hm hpq) (hm hq)] at he
  exact (sub_le_iff_le_add'.mp he)

theorem dyadic_total_lower (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hg : RationalGeodesic X g a b)
    (hR : GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^m)) (hI : DyadicInterval o a b n N j k) :
    kineticLink (fun t => (g t).1) a b ≤
      (g b).2 - (g a).2 + dyadicBudget α C v m n := by
  have he := dyadic_subinterval_cost hα hC hv hD hg hR hI le_rfl hI.2.1.le le_rfl
  rwa [← hI.2.2.2.1,← hI.2.2.2.2.1] at he

theorem dyadic_span (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hD : DyadicControl X o α C v) (hg : RationalGeodesic X g a b)
    (hR : GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^m)) (hI : DyadicInterval o a b n N j k)
    {p : ℕ} (hu : u = dyadicTime o N p) (hu' : u ∈ Icc a b) :
    kineticLink (fun t => (g t).1) a u + kineticLink (fun t => (g t).1) u b ≤
      (g b).2 - (g a).2 + 2 * dyadicBudget α C v m n := by
  subst u
  obtain ⟨hn,hj,hk,rfl,rfl,hδ⟩ := hI
  have hi : DyadicInterval o (dyadicTime o N j) (dyadicTime o N k) n N j k :=
    ⟨hn,hj,hk,rfl,rfl,hδ⟩
  have hl := (dyadicTime_strict o N).le_iff_le.mp hu'.1
  have hr := (dyadicTime_strict o N).le_iff_le.mp hu'.2
  have h₁ := dyadic_subinterval_cost hα hC hv hD hg hR hi le_rfl hl hr
  have h₂ := dyadic_subinterval_cost hα hC hv hD hg hR hi hl hr le_rfl
  linarith only [h₁,h₂]

theorem kineticLink_nonneg (w : RationalTrajectory) (hab : a ≤ b) :
    0 ≤ kineticLink w a b :=
  div_nonneg (sq_nonneg _) (mul_nonneg (by norm_num)
    (sub_nonneg.mpr (by exact_mod_cast hab)))

theorem kineticLink_sq (w : RationalTrajectory) (ha : a ≤ u) (hb : u ≤ b) :
    dist (w a) (w u)^2 ≤ kineticLink w a u * (2 * ((b:ℝ)-(a:ℝ))) := by
  rcases ha.eq_or_lt with rfl | ha
  · rw [dist_self,kineticLink_self,zero_mul,zero_pow (by decide : 2 ≠ 0)]
  have he : 0 < (u:ℝ)-(a:ℝ) := sub_pos.mpr (by exact_mod_cast ha)
  have hc : (u:ℝ)-(a:ℝ) ≤ (b:ℝ)-(a:ℝ) := sub_le_sub (by exact_mod_cast hb) le_rfl
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hc (by norm_num : (0:ℝ) ≤ 2)) (kineticLink_nonneg w ha.le))
  rw [kineticLink,kinetic,div_mul_cancel₀ _ (by positivity)]

theorem excursion_square (hab : a < b) (hu : u ∈ Icc a b)
    (ht : (b:ℝ)-(a:ℝ) ≤ 1) (hD : 0 ≤ D)
    (hx : ‖w a‖ ≤ R) (hy : ‖w b‖ ≤ R)
    (h : kineticLink w a u + kineticLink w u b ≤ kineticLink w a b + 3*D) :
    ‖w u‖^2 ≤ 10*R^2 + 12*D := by
  have he : 0 < (b:ℝ)-(a:ℝ) := sub_pos.mpr (by exact_mod_cast hab)
  have hc := (le_add_of_nonneg_right (kineticLink_nonneg w hu.2)).trans h
  have hd := (kineticLink_sq w hu.1 hu.2).trans
    (mul_le_mul_of_nonneg_right hc (by positivity))
  rw [add_mul,kineticLink,kinetic,div_mul_cancel₀ _ (by positivity)] at hd
  have h₁ := pow_le_pow_left₀ dist_nonneg
    ((dist_le_norm_add_norm (w a) (w b)).trans (add_le_add hx hy)) 2
  have h₂' := dist_triangle 0 (w a) (w u)
  rw [dist_zero_left,dist_zero_left] at h₂'
  have h₂ := pow_le_pow_left₀ (norm_nonneg _) (h₂'.trans (add_le_add hx le_rfl)) 2
  have h₃ := mul_le_mul_of_nonneg_left ht hD
  nlinarith only [h₁,h₂,h₃,hd,sq_nonneg (R - dist (w a) (w u))]

theorem dyadicBudget_mono (hα : 0 < α) (hC : 0 ≤ C) (h : m ≤ k) :
    dyadicBudget α C v m n ≤ dyadicBudget α C v k n := by
  have hh := dyadicSize_pos n
  have he : (m:ℝ) ≤ k := by exact_mod_cast h
  unfold dyadicBudget dyadicWeight
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (by linarith) (by positivity))
    (mul_nonneg (by norm_num) (zero_le_one.trans (dyadicSeries_one hα)))

theorem dyadic_excursion (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hX : RationalComposes X)
    (hD : DyadicControl X o α C v) (hI : DyadicInterval o a b n N j k)
    (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) (hg : RationalGeodesic X g a b)
    (ga : g a = (x,0)) (gb : g b = (y,X (rationalStep a b hI.lt) (x,y)))
    {r p : ℕ} (hm : m ≤ r) (hR : GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^r))
    (hu : dyadicTime o N p ∈ Icc a b) :
    ‖(g (dyadicTime o N p)).1‖^2 ≤
      10*((2:ℝ)^m)^2 + 12 * dyadicBudget α C v r n := by
  have he := dyadic_span hα hC hv hD hg hR hI rfl hu
  have hU := (dyadic_upper hα hC hv hD hX hI hx hy).trans
    (dyadicBudget_mono hα hC hm)
  refine excursion_square (w := (fun t => (g t).1)) hI.lt hu
    (hI.size.trans (dyadicSize_le _)) (dyadicBudget_nonneg hα hC hv r n) ?_ ?_ ?_
  · simpa only [ga] using hx
  · simpa only [gb] using hy
  · refine he.trans ?_
    rw [ga,gb,kineticLink,ga,gb]
    dsimp only
    linarith only [hU]

end FPP3
