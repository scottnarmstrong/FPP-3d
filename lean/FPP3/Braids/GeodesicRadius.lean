module

public import FPP3.Braids.DyadicExcursion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the radius of a geodesic on the finest grid
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {w : RationalTrajectory} {g : BudgetPath} {u : ℚ}

theorem excursion_rank (u V A : ℝ) (hu : 0 ≤ u) (hv : 1 ≤ V) (ha : 0 ≤ A)
    (h : u^2 ≤ 40 + 48*A*(V + 16*u)) :
    u ≤ 1000*(1+A)*V := by
  by_contra! h'
  have hv' : 0 ≤ V := zero_le_one.trans hv
  have hh : 0 ≤ A*V := mul_nonneg ha hv'
  have hl := mul_le_mul_of_nonneg_left hv ha
  have hu' : 1 ≤ u := by linarith only [h',hh,hv]
  have h₁ := mul_le_mul_of_nonneg_left h'.le hu
  have h₂ := mul_le_mul_of_nonneg_left hu' hh
  have h₃ := mul_le_mul_of_nonneg_right hl hu
  have h₄ := mul_le_mul_of_nonneg_right hv hu
  linarith only [h,h₁,h₂,h₃,h₄,hu,hu',hh]

theorem rank_from_radius {R u D : ℝ} (hR : 1 ≤ R) (hD : 0 ≤ D)
    (h : (R*u)^2 ≤ 10*R^2 + 12*D) :
    u^2 ≤ 10 + 12*D := by
  have he : 1 ≤ R^2 := one_le_pow₀ hR
  by_cases hh : u^2 ≤ 10
  · exact hh.trans (le_add_of_nonneg_right (by positivity))
  have hl := mul_le_mul_of_nonneg_left he (sub_nonneg.mpr (le_of_not_ge hh))
  nlinarith only [h,hl]

theorem rank_from_dyadic_radius {r : ℕ} (hD : 0 ≤ D)
    (h : ((2:ℝ)^(m+r))^2 ≤ 10*((2:ℝ)^m)^2 + 12*D) :
    ((r:ℝ)+1)^2 ≤ 10 + 12*D := by
  rw [pow_add] at h
  have he : (r:ℝ)+1 ≤ (2:ℝ)^r := by
    simpa [add_comm,one_add_one_eq_two] using one_add_mul_le_pow (by norm_num : (-2:ℝ) ≤ 1) r
  exact (pow_le_pow_left₀ (by positivity) he 2).trans
    (rank_from_radius (one_le_pow₀ (by norm_num)) hD h)

theorem grid_radius_exists (w : RationalTrajectory) (a b o : ℚ) (N m : ℕ) :
    ∃ r : ℕ, GridRangeBound w a b o N ((2:ℝ)^(m+r)) := by
  obtain ⟨B,hB⟩ := (Set.finite_range
    (fun p : Fin (2^N+1) => ‖w (dyadicTime o N p.val)‖)).bddAbove
  obtain ⟨r,hr⟩ := pow_unbounded_of_one_lt B (by norm_num : (1:ℝ) < 2)
  refine ⟨r,?_⟩
  intro j hj _
  have hh : ‖w (dyadicTime o N j)‖ ≤ B := hB ⟨⟨j,Nat.lt_succ_of_le hj⟩,rfl⟩
  exact (hh.trans hr.le).trans (pow_le_pow_right₀ (by norm_num) (Nat.le_add_left _ _))

theorem minimal_grid_radius (w : RationalTrajectory) (a b o : ℚ) (N m : ℕ) :
    ∃ r : ℕ, GridRangeBound w a b o N ((2:ℝ)^(m+r)) ∧
      (r = 0 ∨ ∃ p ≤ 2^N, dyadicTime o N p ∈ Icc a b ∧
        (2:ℝ)^(m+r) ≤ 2 * ‖w (dyadicTime o N p)‖) := by
  classical
  have he := grid_radius_exists w a b o N m
  refine ⟨Nat.find he,Nat.find_spec he,?_⟩
  rcases Nat.eq_zero_or_pos (Nat.find he) with h | h
  · exact Or.inl h
  right
  have hh := Nat.find_min he (Nat.sub_lt h (by decide : 0 < 1))
  unfold GridRangeBound at hh
  push Not at hh
  obtain ⟨p,hp,ht,hu⟩ := hh
  refine ⟨p,hp,ht,?_⟩
  rw [show m + Nat.find he = m + (Nat.find he - 1) + 1 by omega,pow_succ,mul_comm]
  exact mul_le_mul_of_nonneg_left hu.le (by norm_num)

theorem small_geodesic_radius (hα : 0 < α) (hC : 0 ≤ C) (hv : 0 ≤ v)
    (hX : RationalComposes X)
    (hD : DyadicControl X o α C v) (hI : DyadicInterval o a b n N j k)
    (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) (hg : RationalGeodesic X g a b)
    (ga : g a = (x,0)) (gb : g b = (y,X (rationalStep a b hI.lt) (x,y))) :
    ∃ r : ℕ, GridRangeBound (fun t => (g t).1) a b o N ((2:ℝ)^(m+r)) ∧
      (r:ℝ)^2 ≤ 40 + 48 * dyadicBudget α C v (m+r) n := by
  obtain ⟨r,hr,he⟩ := minimal_grid_radius (fun t => (g t).1) a b o N m
  have hd := dyadicBudget_nonneg hα hC hv (m+r) n
  refine ⟨r,hr,?_⟩
  rcases r with _ | r
  · simp only [Nat.cast_zero,zero_pow (by decide : 2 ≠ 0)]
    positivity
  obtain ⟨p,_,ht,hp⟩ := he.resolve_left (by omega)
  have he := dyadic_excursion hα hC hv hX hD hI hx hy hg ga gb
    (Nat.le_add_right _ _) hr ht
  rw [show m + (r+1) = m+r+1 by omega,pow_succ] at hp
  have hh : (2:ℝ)^(m+r) ≤ ‖(g (dyadicTime o N p)).1‖ := by linarith only [hp]
  have hl := rank_from_dyadic_radius hd
    ((pow_le_pow_left₀ (by positivity) hh 2).trans he)
  rw [Nat.cast_succ]
  linarith only [hl,hd]

end FPP3
