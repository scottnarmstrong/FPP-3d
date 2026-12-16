module

public import FPP3.Directed.UnitTimes
public import FPP3.Braids.ActionBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A continuous path that is optimal at all rational subdivisions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

def RationalOptimal (Y : RationalField) (γ : C(ℝ,BraidSpace)) : Prop :=
  ∀ l m n : ℚ, 0 ≤ l → ∀ hl : l < m, ∀ hm : m < n, n ≤ 1 →
    Y (rationalStep l n (hl.trans hm)) (γ l,γ n) =
      Y (rationalStep l m hl) (γ l,γ m) + Y (rationalStep m n hm) (γ m,γ n)

theorem rational_arc (h : RationalComposes Y) (he : LinearEnvelope Y 0 1 K) (hK : 0 ≤ K)
    (x y : BraidSpace) : ∃ (γ : C(ℝ,BraidSpace)) (R : ℝ), 0 ≤ R ∧
      γ 0 = x ∧ γ 1 = y ∧
      (∀ s t : ℝ, 0 ≤ s → s < t → t ≤ 1 → dist (γ s) (γ t) ≤ R * √(t-s)) ∧
      RationalOptimal Y γ := by
  obtain ⟨g,hg,hg',hopt⟩ := rational_geodesic h 0 1 zero_lt_one x y
  let w (l) := (g l).1
  let D := (g 1).2 - (g 0).2
  have hw : ActionLe Y w (Icc 0 1) 0 1 D :=
    actionLe_of_budget ⟨fun i => (g i).2,le_rfl,geodesic_fitsBudget hopt⟩
  let R := actionModulus 1 K ‖w 0‖ D
  have hp : 0 ≤ R := sqrt_nonneg _
  have hh (l) (hl : l ∈ Icc (0:ℚ) 1) (m) (hm : m ∈ Icc (0:ℚ) 1) (hlm : l ≤ m) :
      dist (w l) (w m) ≤ R * √((m:ℝ)-l) :=
    action_modulus he hK zero_le_one (by norm_num) Subset.rfl
      (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) le_rfl hw hl hm hlm
  obtain ⟨γ,hγ⟩ := extend_path w hp hh
  have h₀ := hγ 0 (left_mem_Icc.mpr zero_le_one)
  have h₁ := hγ 1 (right_mem_Icc.mpr zero_le_one)
  refine ⟨γ,R,hp,by simpa only [Rat.cast_zero,w,hg] using h₀,
    by simpa only [Rat.cast_one,w,hg'] using h₁,?_,?_⟩
  · intro s t hs hst ht
    refine path_limit_bound γ ?_ ⟨hs,hst.le.trans ht⟩ ⟨hs.trans hst.le,ht⟩ hst
    intro l hl m hm hlm
    rw [hγ _ hl,hγ _ hm]
    exact hh l hl m hm hlm
  intro l m n h₀ hl hm h₁
  have hl' : l ∈ Icc (0:ℚ) 1 := ⟨h₀,(hl.trans hm).le.trans h₁⟩
  have hm' : m ∈ Icc (0:ℚ) 1 := ⟨h₀.trans hl.le,hm.le.trans h₁⟩
  have hn' : n ∈ Icc (0:ℚ) 1 := ⟨h₀.trans (hl.trans hm).le,h₁⟩
  rw [hγ _ hl',hγ _ hm',hγ _ hn']
  have hu := hopt l hl' n hn' (hl.trans hm)
  have hv := hopt l hl' m hm' hl
  have ht := hopt m hm' n hn' hm
  unfold w
  unfold ExactStep at hu hv ht
  rw [hu,hv,ht]
  ring

end FPP3
