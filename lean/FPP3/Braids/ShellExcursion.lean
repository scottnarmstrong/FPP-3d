module

public import FPP3.Braids.ShellGeodesic
public import FPP3.Braids.GeodesicSupremum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform control of the spatial excursion from bounded endpoints
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


theorem LocalHorizon.width (h : LocalHorizon r a b D) (hs : s ≤ b) :
    (s:ℝ)-a ≤ 2*D := by
  have he : (s:ℝ) ≤ D := (show (s:ℝ) ≤ b by exact_mod_cast hs).trans h.2.2.2.2
  linarith only [he,h.2.2.2.1]

theorem LocalShellControl.geodesic (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) (hh : LocalHorizon r a b D)
    (hab : a ≤ b) (hd : D ≤ H) (hg : RationalGeodesic X g a b)
    (hx : ‖(g a).1‖ ≤ H) (hy : ‖(g b).1‖ ≤ H) :
    ∀ t ∈ Icc a b, ‖(g t).1‖ ≤ shellExcursion L * H := by
  have hp := zero_lt_one.trans_le (hh.1.trans hd)
  have he := le_mul_of_one_le_left hp.le (shellExcursion_one L)
  refine maximal_absorption (nonempty_Icc.mpr hab) (hg.bounded hX hab) he ?_
  intro M hM hw s hs
  rcases hs.1.eq_or_lt with h' | has
  · rw [← h']
    linarith only [hx,hM,he]
  rcases hs.2.eq_or_lt with h' | hsb
  · rw [h']
    linarith only [hy,hM,he]
  have h₁ : 0 < (s:ℝ)-a := sub_pos.mpr (by exact_mod_cast has)
  have h₂ : 0 < (b:ℝ)-s := sub_pos.mpr (by exact_mod_cast hsb)
  have hk := kinetic_intermediate h₁ h₂ zero_le_one (g a).1 (g b).1 (g s).1
  rw [show (s:ℝ)-a+((b:ℝ)-s)=(b:ℝ)-a by ring] at hk
  have hu := h.excess hL hr hX hh hd hM hg hw has hsb
  exact shell_absorb hp hM (by linarith only [hk,hu,hh.width hsb.le,hd,hx,hy])

theorem LocalShellControl.abs_error (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) (hh : LocalHorizon r a b D)
    (hab : a < b) (hd : D ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) :
    |rationalError X a b x y| ≤ shellBudget L D ((b:ℝ)-a) (shellExcursion L * H) := by
  have hp := hh.1.trans hd
  have he := le_mul_of_one_le_left (zero_le_one.trans hp) (shellExcursion_one L)
  refine abs_le.mpr ⟨neg_le.mp ?_,h.upper hL hr hX hh hab (hp.trans he)
    (hx.trans he) (hy.trans he)⟩
  obtain ⟨g,ha,hb,hg⟩ := rational_geodesic hX.1 _ _ hab x y
  have hw := h.geodesic hL hr hX hh hab.le hd hg (by rw [ha];exact hx) (by rw [hb];exact hy)
  have ht := h.reverse hL hr hX hh hab (hp.trans he) hg hw
  rw [ha,hb] at ht
  exact ht

end FPP3
