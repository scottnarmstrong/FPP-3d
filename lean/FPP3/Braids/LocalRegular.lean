module

public import FPP3.Braids.WorldWindows
public import FPP3.Braids.TranslateRoute
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Deterministic regularity survives a change of origin
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}


theorem translated_error (o : ℚ) (p : BraidSpace) (X : RationalField)
    (a b : ℚ) (x y : BraidSpace) :
    rationalError (translateRational o p X) a b x y =
      rationalError X (a+o) (b+o) (x+p) (y+p) := by
  rw [rationalError,rationalError,translated_cost,Rat.cast_add,Rat.cast_add,
    add_sub_add_right_eq_sub,kinetic,kinetic,dist_add_right]

theorem RegularField.translate (hX : RegularField X) (o : ℚ) (z : BraidSpace) :
    RegularField (translateRational o z X) := by
  refine ⟨?_,?_,?_⟩
  · intro l m n hlm hmn x y
    obtain ⟨hl,hr⟩ := hX.1 _ _ _ (add_lt_add_left hlm o) (add_lt_add_left hmn o) (x+z) (y+z)
    refine ⟨fun p => hl (p+z),?_⟩
    obtain ⟨p,hp⟩ := hr
    refine ⟨p-z,?_⟩
    change X _ (x+z,y+z) = X _ (x+z,p-z+z) + X _ (p-z+z,y+z)
    rw [sub_add_cancel]
    exact hp
  · intro a b
    obtain ⟨K,hK,hl⟩ := hX.2.1 (a+o) (b+o)
    refine ⟨K*(1+2*‖z‖),by positivity,?_⟩
    intro d e hd hde he x y
    rw [translated_error]
    refine (hl _ _ (add_le_add_left hd o) (add_lt_add_left hde o) (add_le_add_left he o)
      (x+z) (y+z)).trans ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hK
    nlinarith only [norm_add_le x z,norm_add_le y z,
      mul_nonneg (norm_nonneg z) (norm_nonneg x),mul_nonneg (norm_nonneg z) (norm_nonneg y)]
  intro a b H ε hε
  obtain ⟨δ,hδ,hl⟩ := hX.2.2 (a+o) (b+o) (H+‖z‖) ε hε
  refine ⟨δ,hδ,?_⟩
  intro d e hd hde he hu x y hx hy
  rw [translated_error]
  exact hl _ _ (add_le_add_left hd o) (add_lt_add_left hde o) (add_le_add_left he o)
    (by simpa only [Rat.cast_add,add_sub_add_right_eq_sub] using hu) _ _
    ((norm_add_le _ _).trans (add_le_add_left hx _))
    ((norm_add_le _ _).trans (add_le_add_left hy _))

theorem RegularField.in_local (hX : RegularField X) (hν : MomentLimit ν) (hr : 0 < r)
    (hr' : (r:ℝ) ≤ 1) (t : ℚ) (z : BraidSpace) :
    RegularField (localField ν hr t z X) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  exact stretch_regular hr (localWidth_pos hν hp hr') (localGauge_pos hν hp hr')
    (localWidth_sq hν hp hr') (hX.translate t z)

end FPP3
