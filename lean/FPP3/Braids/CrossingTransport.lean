module

public import FPP3.Braids.StretchComposition
public import FPP3.Braids.UniformCrossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transport of confined paths under time and space changes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}

theorem action_transport {g : ℚ → ℚ} (hg : StrictMono g) (hab : a ≤ b) (hQ : 0 ≤ Q)
    (h : ∀ l m : ℚ, ∀ h : l < m, ∀ x y : BraidSpace,
      X (rationalStep l m h) (W • x,W • y) = Q * Y (rationalStep (g l) (g m) (hg h)) (x,y))
    (ha : ActionLe Y w (Icc (g a) (g b)) (g a) (g b) D) :
    ActionLe X (fun t => W • w (g t)) (Icc a b) a b (Q*D) := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff (hg.monotone hab)).mp ha
  refine actionLe_of_budget ⟨fun t => Q*p (g t),?_,?_⟩
  · rw [← mul_sub]
    exact mul_le_mul_of_nonneg_left hp hQ
  intro l hl m hm hlm
  have he (t : ℚ) (ht : t ∈ Icc a b) : g t ∈ Icc (g a) (g b) :=
    ⟨hg.monotone ht.1,hg.monotone ht.2⟩
  change X _ (W • w (g l),W • w (g m)) ≤ Q*p (g m)-Q*p (g l)
  rw [h,← mul_sub]
  exact mul_le_mul_of_nonneg_left (hp' _ (he _ hl) _ (he _ hm) (hg hlm)) hQ

theorem crossing_transport {g : ℚ → ℚ} (hg : StrictMono g) (hab : a ≤ b)
    (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y) (hW : 0 ≤ W) (hQ : 0 ≤ Q)
    (h : ∀ l m : ℚ, ∀ h : l < m, ∀ x y : BraidSpace,
      X (rationalStep l m h) (W • x,W • y) = Q * Y (rationalStep (g l) (g m) (hg h)) (x,y))
    (hy : Y ∈ ballCrossing (g a) (g b) B D) :
    X ∈ ballCrossing a b (W*B) (Q*D) := by
  obtain ⟨w,hw,hw',he,ha⟩ := (confinedCrossing_iff hY (hg.monotone hab)).mp hy
  refine (confinedCrossing_iff hX hab).mpr
    ⟨_,?_,?_,?_,action_transport hg hab hQ h ha⟩
  · rw [hw,smul_zero]
  · rw [hw',smul_zero]
  intro l hl
  have hh := he (g l) ⟨hg.monotone hl.1,hg.monotone hl.2⟩
  rw [mem_closedBall,dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_nonneg hW]
  rw [mem_closedBall,dist_zero_right] at hh
  exact mul_le_mul_of_nonneg_left hh hW

theorem stretch_crossing (ha : 0 < a) (hW : 0 < W) (hQ : 0 < Q)
    (hU : W^2 = (a:ℝ)*Q) (hX : RegularField X)
    (h : stretchField ha W Q X ∈ ballCrossing 0 1 B D) :
    X ∈ ballCrossing 0 a (W*B) (Q*D) := by
  let g (t : ℚ) := t/a
  have hg : StrictMono g := fun _ _ ht => div_lt_div_of_pos_right ht ha
  refine crossing_transport hg ha.le hX.2.1 (stretch_global ha hW hQ hU hX.2.1) hW.le hQ.le ?_ ?_
  · intro l m hlm x y
    have he : stretchStep ha (rationalStep (g l) (g m) (hg hlm)) = rationalStep l m hlm := by
      apply Subtype.ext
      exact Prod.ext (mul_div_cancel₀ _ ha.ne') (mul_div_cancel₀ _ ha.ne')
    rw [stretchField_eval,he,mul_div_cancel₀ _ hQ.ne']
  simpa only [g,zero_div,div_self ha.ne'] using h

end FPP3
